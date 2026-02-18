#!/bin/bash
# Quick Deal Research Script
# Usage: bash quick-deal-research.sh "product name"

PRODUCT="$1"

if [ -z "$PRODUCT" ]; then
  echo "Usage: bash quick-deal-research.sh \"product name\""
  exit 1
fi

echo "🔍 Researching: $PRODUCT"
echo "===================="
echo ""

# Shopee search link
SHOPEE_URL="https://shopee.sg/search?keyword=$(echo "$PRODUCT" | sed 's/ /%20/g')"
echo "📦 Shopee Search:"
echo "$SHOPEE_URL"
echo ""

# Google Trends (manual check reminder)
TRENDS_URL="https://trends.google.com/trends/explore?geo=SG&q=$(echo "$PRODUCT" | sed 's/ /%20/g')"
echo "📈 Google Trends (SG):"
echo "$TRENDS_URL"
echo ""

# Category mapping for commission estimates
echo "💰 Estimated Commission Category:"
case "$PRODUCT" in
  *phone*|*case*|*charger*|*cable*) echo "Electronics: 3-5%" ;;
  *vitamin*|*supplement*|*health*) echo "Health & Wellness: 4-8%" ;;
  *athleisure*|*sportswear*|*yoga*) echo "Fashion/Athleisure: 5-10%" ;;
  *pop*mart*|*collectible*|*toy*) echo "Collectibles: 3-6%" ;;
  *home*|*organizer*|*storage*) echo "Home & Living: 3-7%" ;;
  *) echo "General: 3-5% (check Shopee Affiliate dashboard)" ;;
esac
echo ""

# Quick checklist
echo "✅ Quick Evaluation Checklist:"
echo "[ ] Check Shopee stock availability"
echo "[ ] Verify commission rate in affiliate dashboard"
echo "[ ] Look for active vouchers to stack"
echo "[ ] Check competing Telegram channels for saturation"
echo "[ ] Draft post using template"
echo ""

echo "💡 Next: Open links above + score using Deal Evaluator matrix"
