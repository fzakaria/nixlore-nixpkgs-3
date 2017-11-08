From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glibc-2.26 breaks c2hs Haskell code generator
Date: Wed, 08 Nov 2017 22:14:10 +0000
Message-ID: <31411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31411
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue breaks all Haskell packages that use `c2hs`, like `alsa-mixer`: https://hydra.nixos.org/build/63775150

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31411
