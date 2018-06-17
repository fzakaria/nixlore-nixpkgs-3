From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lyx: Fixes building with Qt5.11
Date: Sun, 17 Jun 2018 12:00:16 +0000
Message-ID: <42126.c397874054@nixpkgs.nixlore.dev>
In-Reply-To: <42126@nixpkgs.nixlore.dev>
References: <42126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42126#issuecomment-397874054
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42126&attempt_id=65cdb1d9-860c-43b5-826b-c4c12d20c275)

Attempted: lyx

Partial log (click to expand)
```
/nix/store/k812i07sma3jxzz7i6girw251dd67c5r-lyx-2.3.0/share/lyx/scripts/listerrors: interpreter directive changed from "/usr/bin/env python" to "/nix/store/nk1fsyn21g4pmchac1y9skmxryha7m64-python-2.7.15/bin/python"
/nix/store/k812i07sma3jxzz7i6girw251dd67c5r-lyx-2.3.0/share/lyx/scripts/gnuplot2pdf.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/nk1fsyn21g4pmchac1y9skmxryha7m64-python-2.7.15/bin/python"
/nix/store/k812i07sma3jxzz7i6girw251dd67c5r-lyx-2.3.0/share/lyx/scripts/svg2pstex.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/nk1fsyn21g4pmchac1y9skmxryha7m64-python-2.7.15/bin/python"
/nix/store/k812i07sma3jxzz7i6girw251dd67c5r-lyx-2.3.0/share/lyx/scripts/svg2pdftex.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/nk1fsyn21g4pmchac1y9skmxryha7m64-python-2.7.15/bin/python"
/nix/store/k812i07sma3jxzz7i6girw251dd67c5r-lyx-2.3.0/share/lyx/configure.py: interpreter directive changed from " /usr/bin/env python" to "/nix/store/nk1fsyn21g4pmchac1y9skmxryha7m64-python-2.7.15/bin/python"
/nix/store/k812i07sma3jxzz7i6girw251dd67c5r-lyx-2.3.0/share/lyx/lyx2lyx/lyx2lyx: interpreter directive changed from " /usr/bin/env python" to "/nix/store/nk1fsyn21g4pmchac1y9skmxryha7m64-python-2.7.15/bin/python"
checking for references to /build in /nix/store/k812i07sma3jxzz7i6girw251dd67c5r-lyx-2.3.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/k812i07sma3jxzz7i6girw251dd67c5r-lyx-2.3.0
```
