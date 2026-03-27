#!/bin/bash
# Security analysis script for vuln_django_play

echo "Running Bandit Security Analysis..."
echo "=================================="

# Run Bandit on Django application code only
echo "Scanning Django application code..."
bandit -r polls/ vuln_django/ manage.py -f txt

echo ""
echo "Scanning specific files for detailed analysis..."
bandit polls/views.py -f txt -v

echo ""
echo "To generate JSON report:"
echo "bandit -r polls/ vuln_django/ -f json -o bandit-security-report.json"

echo ""
echo "To scan with high confidence only:"
echo "bandit -r polls/ vuln_django/ -c bandit.yaml --confidence-level high"