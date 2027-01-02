From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wireshark: security issues < 4.6.11
Date: Sat, 02 Jan 2027 13:56:49 +0000
Message-ID: <610629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610629
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0070)

## [CVE-2026-152830](https://tracker.security.nixos.org/suggestions/by-id/101767) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-152830))

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Out-of-bounds Read in Wireshark**
Multiple protocol dissector crashes in 5.0.0 and 4.6.0 to 4.6.10 allows denial of service

### References

- https://gitlab.com/wireshark/wireshark/-/work_items/21854
- https://www.wireshark.org/security/wnpa-sec-2026-160.html

## [CVE-2026-152833](https://tracker.security.nixos.org/suggestions/by-id/101881) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-152833))

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Use of Uninitialized Variable in Wireshark**
SPDY and IMF protocol dissector crashes in 5.0.0 and 4.6.0 to 4.6.10 allows denial of service

### References

- https://gitlab.com/wireshark/wireshark/-/work_items/21858
- https://www.wireshark.org/security/wnpa-sec-2026-163.html

## [CVE-2026-152839](https://tracker.security.nixos.org/suggestions/by-id/101889) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-152839))

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Use After Free in Wireshark**
Multiple protocol dissector crashes in 5.0.0 and 4.6.0 to 4.6.10 allows denial of service

### References

- https://gitlab.com/wireshark/wireshark/-/work_items/21849
- https://www.wireshark.org/security/wnpa-sec-2026-156.html

## [CVE-2026-152838](https://tracker.security.nixos.org/suggestions/by-id/102135) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-152838))

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Integer Overflow or Wraparound in Wireshark**
Multiple protocol dissector crashes and infinite loops in 5.0.0 and 4.6.0 to 4.6.10 allows denial of service

### References

- https://gitlab.com/wireshark/wireshark/-/work_items/21850
- https://www.wireshark.org/security/wnpa-sec-2026-157.html

## [CVE-2026-153957](https://tracker.security.nixos.org/suggestions/by-id/102197) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-153957))

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Improper Neutralization of Input During Web Page Generation in Wireshark**
The Capture File Properties dialog in 5.0.0 and 4.6.0 to 4.6.10 could leak NTLM credentials on Windows

### References

- https://gitlab.com/wireshark/wireshark/-/work_items/21820 (`exploit`)
- https://www.wireshark.org/security/wnpa-sec-2026-166.html

## [CVE-2026-152844](https://tracker.security.nixos.org/suggestions/by-id/102320) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-152844))

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**NULL Pointer Dereference in Wireshark**
TCPCL protocol dissector crash in 5.0.0 and 4.6.0 to 4.6.10 allows denial of service

### References

- https://gitlab.com/wireshark/wireshark/-/work_items/21782 (`exploit`)
- https://www.wireshark.org/security/wnpa-sec-2026-151.html

## [CVE-2026-152835](https://tracker.security.nixos.org/suggestions/by-id/101797) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-152835))

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Loop with Unreachable Exit Condition in Wireshark**
Multiple protocol dissector infinite loops in 5.0.0 and 4.6.0 to 4.6.10 allows denial of service

### References

- https://gitlab.com/wireshark/wireshark/-/work_items/21857
- https://www.wireshark.org/security/wnpa-sec-2026-162.html

## [CVE-2026-152840](https://tracker.security.nixos.org/suggestions/by-id/101905) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-152840))

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Access of Resource Using Incompatible Type in Wireshark**
Multiple protocol dissector crashes in 5.0.0 and 4.6.0 to 4.6.10 allows denial of service

### References

- https://gitlab.com/wireshark/wireshark/-/work_items/21848
- https://www.wireshark.org/security/wnpa-sec-2026-155.html

## [CVE-2026-152834](https://tracker.security.nixos.org/suggestions/by-id/102206) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-152834))

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Out-of-bounds Write in Wireshark**
ESP protocol dissector crash in 5.0.0 and 4.6.0 to 4.6.10 allows denial of service

### References

- https://gitlab.com/wireshark/wireshark/-/work_items/21855
- https://www.wireshark.org/security/wnpa-sec-2026-161.html

## [CVE-2026-152832](https://tracker.security.nixos.org/suggestions/by-id/102076) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-152832))

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Loop with Unreachable Exit Condition in Wireshark**
SMPP protocol dissector infinite loop in 5.0.0 and 4.6.0 to 4.6.10 allows denial of service

### References

- https://gitlab.com/wireshark/wireshark/-/work_items/21809
- https://www.wireshark.org/security/wnpa-sec-2026-164.html

## [CVE-2026-152837](https://tracker.security.nixos.org/suggestions/by-id/102153) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-152837))

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Uncontrolled Recursion in Wireshark**
Multiple protocol dissector crashes in 5.0.0 and 4.6.0 to 4.6.10 allows denial of service

### References

- https://gitlab.com/wireshark/wireshark/-/work_items/21853
- https://www.wireshark.org/security/wnpa-sec-2026-159.html

## [CVE-2026-152843](https://tracker.security.nixos.org/suggestions/by-id/102155) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-152843))

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**NULL Pointer Dereference in Wireshark**
Multiple protocol dissector crashes in 5.0.0 and 4.6.0 to 4.6.10 allows denial of service

### References

- https://gitlab.com/wireshark/wireshark/-/work_items/21843
- https://www.wireshark.org/security/wnpa-sec-2026-152.html

## [CVE-2026-152831](https://tracker.security.nixos.org/suggestions/by-id/101972) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-152831))

**7.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**External Control of File Name or Path in Wireshark**
The Export Objects dialog "Preview" feature could execute code in 5.0.0 and 4.6.0 to 4.6.10 allows code execution

### References

- https://gitlab.com/wireshark/wireshark/-/work_items/21815
- https://www.wireshark.org/security/wnpa-sec-2026-165.html

## [CVE-2026-152841](https://tracker.security.nixos.org/suggestions/by-id/101981) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-152841))

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Allocation of Resources Without Limits or Throttling in Wireshark**
TTL file parser memory exhaustion in 5.0.0 and 4.6.0 to 4.6.10 allows denial of service

### References

- https://www.wireshark.org/security/wnpa-sec-2026-154.html
- https://gitlab.com/wireshark/wireshark/-/merge_requests/28544

## [CVE-2026-152842](https://tracker.security.nixos.org/suggestions/by-id/101982) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-152842))

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Inefficient Algorithmic Complexity in Wireshark**
Multiple protocol dissector hangs and memory leaks in 5.0.0 and 4.6.0 to 4.6.10 allows denial of service

### References

- https://gitlab.com/wireshark/wireshark/-/work_items/21847
- https://www.wireshark.org/security/wnpa-sec-2026-153.html

## [CVE-2026-152845](https://tracker.security.nixos.org/suggestions/by-id/102039) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-152845))

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Improperly Controlled Sequential Memory Allocation in Wireshark**
XMPP protocol dissector memory leak in 5.0.0 and 4.6.0 to 4.6.10 allows denial of service

### References

- https://gitlab.com/wireshark/wireshark/-/work_items/21793 (`exploit`)
- https://www.wireshark.org/security/wnpa-sec-2026-150.html

## [CVE-2026-152836](https://tracker.security.nixos.org/suggestions/by-id/102280) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-152836))

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Improper Handling of Highly Compressed Data (Data Amplification) in Wireshark**
Multiple protocol dissector memory leaks and exhaustion in 5.0.0 and 4.6.0 to 4.6.10 allows denial of service

### References

- https://gitlab.com/wireshark/wireshark/-/work_items/21851
- https://www.wireshark.org/security/wnpa-sec-2026-158.html

## Affected packages

- `tshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+tshark+in%3Atitle))
  - 4.6.10@master
  - 4.6.10@release-26.11
- `wireshark` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark+in%3Atitle))
  - 4.6.10@master
  - 4.6.10@release-26.11
- `wireshark-qt` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-qt+in%3Atitle))
  - 4.6.10@master
  - 4.6.10@release-26.11
- `wireshark-cli` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wireshark-cli+in%3Atitle))
  - 4.6.10@master
  - 4.6.10@release-26.11

## Affected package maintainers

@bjornfor, @fpletz

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610629
