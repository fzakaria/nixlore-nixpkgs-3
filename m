From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] .editorconfig: fix invalid value for diffs/patches
Date: Wed, 20 May 2020 03:19:07 +0000
Message-ID: <88239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88239
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/87919

Despite being a fairly common pattern in `.editorconfig` files and being accepted by some editors/linters, it seems `ignore` is not a valid value.

`unset` is what is listed in the specification.

https://editorconfig-specification.readthedocs.io/en/latest/#supported-pairs

cc @Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/pull/88239
base-commit: 69232bc088d517abd1a7d49b7dbbafc04b783c6a
