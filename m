From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bazel: 0.9 -> 0.10.1
Date: Thu, 15 Feb 2018 11:52:11 +0000
Message-ID: <35002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35002
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, remove the bazel_0_9 attribute that refers to `.../bazel/default.nix`.
It makes no sense to provide a versioned attribute to increment it on each update.
One could update `default.nix` without updating `all-packages.nix`.

This package builds an works on NixOS, and is not otherwise used in nixpkgs (only bazel_0_4 is used).

/cc @sigma, @mboes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35002
base-commit: 5646300ca4b314087007ade2dcbcbdecc3266eb5
