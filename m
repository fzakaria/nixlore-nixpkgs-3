From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documenso Webhooks get-all-webhooks-by-event-trigger.ts getAllWebhooksByEventTrigger authorization
Date: Sat, 02 Jan 2027 13:49:18 +0000
Message-ID: <610606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610606
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0048)

## [CVE-2026-162744](https://tracker.security.nixos.org/suggestions/by-id/104001) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162744))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:L/VA:L/SC:N/SI:N/SA:N/E:X
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Exploit Maturity (E): Not Defined (X)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
- Modified Vulnerable System Impact Availability (MVA): Low (L)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)

**Documenso Webhooks get-all-webhooks-by-event-trigger.ts getAllWebhooksByEventTrigger authorization**
A security vulnerability has been detected in Documenso 2.13.0/2.21.1/2.22.0/2.23.1. Impacted is the function getAllWebhooksByEventTrigger of the file packages/lib/server-only/webhooks/get-all-webhooks-by-event-trigger.ts of the component Webhooks Handler. Such manipulation leads to authorization bypass. It is possible to launch the attack remotely. The vendor was contacted early about this disclosure but did not respond in any way.

### References

- [VDB-467781 | Documenso Webhooks get-all-webhooks-by-event-trigger.ts getAllWebhooksByEventTrigger authorization](https://vuldb.com/vuln/467781) (`vdb-entry`, `technical-description`)
- [Submit #1146549 | documenso 2.22.0 Broken Access Control (IDOR)](https://vuldb.com/submit/1146549) (`third-party-advisory`)
- [VDB-467781 | CTI Indicators (IOB, IOC, IOA)](https://vuldb.com/vuln/467781/cti) (`permissions-required`, `signature`)
- [CVE-2026-162744 | CVE Analysis and Report](https://vuldb.com/cve/CVE-2026-162744) (`third-party-advisory`)
- https://github.com/documenso/documenso/ (`product`)
- https://github.com/documenso/documenso/security/advisories/GHSA-vc88-qfxp-vm28 (`broken-link`)

## Affected packages

- `documenso` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+documenso+in%3Atitle))
  - 2.21.1@master
  - 2.21.1@release-26.11

## Affected package maintainers

@happysalada

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610606
