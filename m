From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xib2nib: clean up
Date: Wed, 06 Nov 2019 17:09:56 +0000
Message-ID: <72910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72910
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package xib2nib has a commit version packaged that is not even in the master branch, but a branch called "test"!

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/xib2nib/default.nix
https://github.com/matthewbauer/xib2nib/commit/97c6a53aab83d919805efcae33cf80690e953d1e

@matthewbauer please get the repo in a clean state (merge commit to master branch, tag version e.g. 0.1) and update the nix package and add a version.

or remove the nix package if it is not relevant anymore

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72910
