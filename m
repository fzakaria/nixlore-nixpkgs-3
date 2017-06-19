From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: spyder for Python 3 broken (nixos.python35Packages.spyder)
Date: Mon, 19 Jun 2017 10:40:45 +0000
Message-ID: <26708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26708
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The spyder-package for Python 3 cannot be installed:

$ nix-env -iA nixos.python35Packages.spyder
installing 'spyder-2.3.8'
error: libxml2 is not supported for interpreter python3.5m

* System: NixOS 17.03.1247
* Nix version: nix-env (Nix) 1.11.8

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26708
