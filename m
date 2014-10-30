From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wget: Update to 1.16 (fix CVE-2014-4877)
Date: Thu, 30 Oct 2014 07:38:52 +0000
Message-ID: <4728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4728
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch updates wget to the current version, 1.16. This release fixes a remotely exploitable security issue: CVE-2014-4877.

A dependency on libidn was added and the testsuite now depends on python3. A hack for the perl part of the testsuite and a patch that disables a test were removed because they are not needed anymore.

As I intend to take care of wget in the future, I added myself to the maintainers.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4728
base-commit: 9173944fc5d145e0dc4a564655f7f6071d8a078b
