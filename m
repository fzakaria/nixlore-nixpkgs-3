From: "balajisivaraman" <balajisivaraman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add Meslo LG & Meslo LG DZ fonts
Date: Sun, 26 Oct 2014 13:53:14 +0000
Message-ID: <4674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4674
X-GitHub-Login: balajisivaraman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a neat little font set which is missing from the package repository. It is absolutely great for coding.

As per the [discussion](https://github.com/balajisivaraman/nixpkgs/commit/425e6965df82f381686f7c445b96b2a71fec207a#commitcomment-8315049) with @Fuuzetsu, I've updated the package to use `stdenv.mkDerivation` instead of the old `builderDefsPackage`. It seems a lot cleaner now and builds without any errors as well.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4674
base-commit: f100b7221a49d52143bfeda9a2d7e4158cdb1588
