# Security Analysis with Bandit - Django Project

## Quick Commands

### Basic Security Scan
```bash
bandit -r polls/ vuln_django/ manage.py
```

### Generate JSON Report
```bash
bandit -r polls/ vuln_django/ -f json -o security-report.json
```

### High Confidence Issues Only
```bash
bandit -r polls/ vuln_django/ --confidence-level high
```

### Exclude Test Files
```bash
bandit -r polls/ vuln_django/ --skip B101
```

### Custom Configuration
```bash
bandit -r . -c .bandit
```

## Key Security Issues Bandit Detects

- **B101**: Use of assert (removed in production)
- **B102**: Test for world-writable files  
- **B103**: Setting bad file permissions
- **B104**: Binding to all interfaces
- **B105**: Hardcoded password strings
- **B106**: Test for use of hard-coded password argument
- **B107**: Test for bind to all interfaces
- **B108**: Hardcoded temporary file/directory
- **B110**: Try/Except/Pass pattern
- **B201**: Flask app with debug=True
- **B301**: Pickle usage (deserialization risk)
- **B501**: Test for SSL/TLS issues
- **B601**: Shell injection via paramiko
- **B602**: Subprocess with shell=True
- **B701**: Test for jinja2 autoescape

## Limitations

Bandit is a **static analysis tool** with some limitations:

❌ **Cannot detect:**
- Dynamic SQL injection (runtime constructed queries)
- CSRF bypass from @csrf_exempt
- Logic flaws and business logic vulnerabilities
- Authentication/authorization bypasses
- Template injection (autoescape disabled)

✅ **Good at detecting:**
- Hardcoded credentials
- Insecure random number generation
- Known vulnerable functions
- File permission issues
- SSL/TLS misconfigurations

## Integration Tips

### CI/CD Integration
Add to your pipeline:
```bash
bandit -r polls/ vuln_django/ -f json -o bandit-report.json
```

### Pre-commit Hook
```bash
# .git/hooks/pre-commit
#!/bin/bash
bandit -r polls/ vuln_django/ --exit-zero
```

### VS Code Integration
Install the "Bandit" extension for real-time analysis.

## Additional Security Tools

For comprehensive security testing, combine Bandit with:

- **django-security-check**: Django-specific security linter
- **safety**: Check dependencies for known vulnerabilities  
- **semgrep**: Advanced static analysis
- **OWASP ZAP**: Dynamic application security testing
- **Manual code review**: Critical for complex vulnerabilities