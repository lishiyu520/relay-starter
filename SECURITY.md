# Security Policy

## Reporting a vulnerability

Please do not disclose security issues in public issues or pull requests.

Use GitHub's private vulnerability reporting: open the repository's **Security** tab and choose **Report a vulnerability**. Include the affected commit or image tag, a clear reproduction, and the impact you observed.

This is a small volunteer-maintained starter project, so there is no guaranteed response SLA, but reports will be reviewed as soon as possible.

## Scope and deployment notes

- This repository only contains a Dockerfile and a small startup script. The real service configuration is supplied at container runtime through the `XRAY_CONFIG_B64` environment variable.
- Never commit real configurations, private keys, credentials, or tokens. Inject them through your deployment platform's secret mechanism instead.
- Base64 is encoding, not encryption: anyone who can read the container's environment or configuration can read the decoded config. Restrict access to the host and runtime environment accordingly.
- Vulnerabilities in the upstream image or in Xray itself should be reported to their respective maintainers as well.
