From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aarch64 stdenv bootstrap tests failing
Date: Mon, 14 Aug 2017 11:35:33 +0000
Message-ID: <28257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28257
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

See https://hydra.nixos.org/build/58635581

Since 332a60cbd18 the tests are no longer hidden from Hydra's unstable job, and consequently the aarch64 segfault is currently blocking the nixpkgs channel.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28257
