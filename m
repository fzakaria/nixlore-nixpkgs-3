From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Fix pkgsi686Linux assertion
Date: Sat, 03 Nov 2018 06:01:13 +0000
Message-ID: <49670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49670
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As seen in https://hydra.nixos.org/build/82962379/, we should not do pkgsi686Linux on aarch64 as we can't execute those binaries.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/49670
base-commit: 08b5cffe878bcc7ea230043332db53a0ef8d2758
