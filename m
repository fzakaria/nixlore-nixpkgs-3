From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Snipe-IT 8.8.4 before 8.8.7 License Key Disclosure via MCP list_licenses
Date: Wed, 23 Dec 2026 14:49:42 +0000
Message-ID: <606501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606501
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4150)

## [CVE-2026-158275](https://tracker.security.nixos.org/suggestions/by-id/99745) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-158275))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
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
- Exploit Maturity (E): Not Defined (X)

**Snipe-IT 8.8.4 before 8.8.7 License Key Disclosure via MCP list_licenses**
Snipe-IT 8.8.4 before 8.8.7 contains an observable discrepancy vulnerability in the MCP list_licenses tool that searches masked license serials without checking viewKeys permission. Authenticated users with license index access can search candidate product key values and infer masked license keys from which licenses are returned.

### References

- [snipe-it v8.8.7 Release Notes](https://github.com/grokability/snipe-it/releases/tag/v8.8.7) (`release-notes`)
- https://github.com/grokability/snipe-it/commit/0891a7fa710879b4028be7b0faaf41fc5464d660 (`patch`)
- https://github.com/grokability/snipe-it/blob/v8.8.6/app/Mcp/Tools/ListLicensesTool.php#L78-L82 (`technical-description`)
- [VulnCheck Advisory: Snipe-IT 8.8.4 before 8.8.7 License Key Disclosure via MCP list_licenses](https://www.vulncheck.com/advisories/snipe-it-8.8.4-before-8.8.7-license-key-disclosure-via-mcp-list-licenses) (`third-party-advisory`)

## Affected packages

- `snipe-it` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+snipe-it+in%3Atitle))
  - 8.8.5@master
  - 8.8.5@release-26.05
  - 8.8.5@release-26.11

## Affected package maintainers

@yayayayaka

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606501
