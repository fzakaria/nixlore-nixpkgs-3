From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt55.qttools cmake file broken
Date: Sun, 07 Aug 2016 22:49:44 +0000
Message-ID: <17585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17585
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From http://hydra.nixos.org/build/38315739/nixlog/1/raw:

> CMake Error at /tmp/nix-build-musescore-2.0.2.drv-0/tmp.N6EUAOnpzG/lib/cmake/Qt5Help/Qt5HelpConfig.cmake:13 (message):
>   The imported target "Qt5::Help" references the file
> 
> ```
>  "/bin/qcollectiongenerator"
> ```
> 
>   but this file does not exist.

@bbenoist @qknight @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17585
