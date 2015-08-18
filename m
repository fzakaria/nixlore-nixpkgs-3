From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] glibc: apply four security fixes from upstream
Date: Tue, 18 Aug 2015 19:03:38 +0000
Message-ID: <9325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9325
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2014-8121, CVE-2015-1781 and two unnumbered problems (apparently). All these commits should be contained in the 2.22 release, but we don't want that yet due to unresolved locale incompatibilities. https://github.com/NixOS/nix/issues/599

I hate to cause another mass rebuild for the release, but glibc CVEs look like a good-enough reason. Any thoughts?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9325
base-commit: 2ac70270e87f19194440044a456a520341ec5dbc
