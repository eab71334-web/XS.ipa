#!/bin/bash
# ===================================================
# XS-ipa Setup Script
# إعداد المستودع وتحميل الشهادات كـ GitHub Secrets
# ===================================================

set -e

echo "🚀 XS-ipa Setup"
echo "=================="

# التحقق من وجود gh CLI
if ! command -v gh &> /dev/null; then
  echo "❌ يرجى تثبيت GitHub CLI أولاً: https://cli.github.com"
  exit 1
fi

# التحقق من تسجيل الدخول
if ! gh auth status &> /dev/null; then
  echo "🔐 تسجيل الدخول لـ GitHub..."
  gh auth login
fi

REPO=$(gh repo view --json nameWithOwner -q .nameWithOwner 2>/dev/null || echo "")
if [ -z "$REPO" ]; then
  echo "❌ هذا المجلد ليس مستودع GitHub"
  echo "شغّل: gh repo create XS-ipa --public"
  exit 1
fi

echo "📦 المستودع: $REPO"
echo ""

# مسار الشهادات
P12_FILE="${1:-Ecolab_Inc.p12}"
PROVISION_FILE="${2:-Ecolab_Inc.mobileprovision}"
P12_PASSWORD="${3:-AppleP12.com}"

if [ ! -f "$P12_FILE" ]; then
  echo "❌ ملف p12 غير موجود: $P12_FILE"
  echo "الاستخدام: ./setup.sh [ملف.p12] [ملف.mobileprovision] [كلمة المرور]"
  exit 1
fi

if [ ! -f "$PROVISION_FILE" ]; then
  echo "❌ ملف mobileprovision غير موجود: $PROVISION_FILE"
  exit 1
fi

echo "🔐 تحميل الشهادات كـ GitHub Secrets..."

# تشفير الملفات بـ base64
P12_B64=$(base64 < "$P12_FILE" | tr -d '\n')
PROVISION_B64=$(base64 < "$PROVISION_FILE" | tr -d '\n')

# رفع الـ Secrets
echo "$P12_B64" | gh secret set P12_BASE64 --repo "$REPO"
echo "✅ P12_BASE64"

echo "$P12_PASSWORD" | gh secret set P12_PASSWORD --repo "$REPO"
echo "✅ P12_PASSWORD"

echo "$PROVISION_B64" | gh secret set PROVISION_BASE64 --repo "$REPO"
echo "✅ PROVISION_BASE64"

echo ""
echo "✅ اكتمل الإعداد!"
echo ""
echo "📋 التالي:"
echo "  1. اذهب لـ GitHub Actions في المستودع"
echo "  2. شغّل workflow باسم 'Sign IPA'"
echo "  3. أدخل رابط IPA واسم التطبيق"
echo ""
echo "🌐 المستودع: https://github.com/$REPO"
