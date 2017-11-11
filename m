From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "qt5: Add qtnetworkauth submodule"
Date: Sat, 11 Nov 2017 16:54:33 +0000
Message-ID: <31528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31528
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#28480. These changes break Nixpkgs evaluation:

~~~
error: anonymous function at /home/simons/.nix-defexpr/pkgs/development/libraries/qt-5/5.9/qtnetworkauth.nix:1:1 called without required argument 'qtSubmodule', at /home/simons/.nix-defexpr/lib/customisation.nix:74:12
~~~

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31528
base-commit: c6d9b5d96aa14855e200f5030c22a17a74559c02
