From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libelf: Fix cross-compile by adding glibc as a native build input.
Date: Mon, 26 Jan 2015 18:05:58 +0000
Message-ID: <5991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5991
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For cross-compiling, native glibc is needed for the "gencat" program.

Nnote: it is not possible to test this with the current nixpkgs due to general cross-compile regressions.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5991
base-commit: 593e829d18bea2d4fd95b0f4068059a3e213037a
