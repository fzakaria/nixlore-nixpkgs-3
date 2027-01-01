From: "MuntasirSZN" <MuntasirSZN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] aerospike: 8.0.0.10 -> 8.2.0.1
Date: Fri, 01 Jan 2027 16:35:45 +0000
Message-ID: <610214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610214
X-GitHub-Login: MuntasirSZN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `aerospike-server` to 8.2.0.1, addressing the security issues reported in #600784 (including CVE-2026-55756 and CVE-2026-55702).

Also adjusts the `gen_version` substitution to match upstream's refactored `build/version` script.

Fixes #600784.

Build tested on `x86_64-linux`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/610214
base-commit: 506c8bc5cb3287ad6ce9e91b7d165ba616bfb002
