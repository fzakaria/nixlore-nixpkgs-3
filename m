From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] smlnj: build on darwin
Date: Tue, 21 Jul 2015 22:47:37 +0000
Message-ID: <8935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8935
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change lets the SMLNJ build system use the Mac OSX SDK when building on darwin. It does so by replacing some Xcode detection logic with a direct reference to the `osx_sdk` Nix package.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8935
base-commit: df6381afecee4aebc559ea94f72acaa7dbd6c6ed
