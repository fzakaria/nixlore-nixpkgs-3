From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: $NIX_CC/nix-support/dynamic-linker no longer exists
Date: Tue, 12 Sep 2017 15:01:04 +0000
Message-ID: <29278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29278
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On NixOS `17.09.git.b50193f` `dynamic-linker` no longer exists in `$NIX_CC/nix-support/` which is breaking some packages. Please see https://github.com/mozilla/nixpkgs-mozilla/issues/66#issuecomment-328828611 for details.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29278
