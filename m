From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lyx: Fixes building with Qt5.11
Date: Sun, 17 Jun 2018 11:22:14 +0000
Message-ID: <42126.c397872048@nixpkgs.nixlore.dev>
In-Reply-To: <42126@nixpkgs.nixlore.dev>
References: <42126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42126#issuecomment-397872048
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42126&attempt_id=62b45109-51c6-47b0-9313-5d786b51f935)

Attempted: lyx

Partial log (click to expand)
```
/nix/store/xwaw299i0iw3mlricavcng9ar9ssyvhq-lyx-2.3.0/share/lyx/lyx2lyx/lyx2lyx: interpreter directive changed from " /usr/bin/env python" to "/nix/store/nwsww2h72aa6040sg3yzprl9qrhkgymx-python-2.7.15/bin/python"
/nix/store/xwaw299i0iw3mlricavcng9ar9ssyvhq-lyx-2.3.0/share/lyx/configure.py: interpreter directive changed from " /usr/bin/env python" to "/nix/store/nwsww2h72aa6040sg3yzprl9qrhkgymx-python-2.7.15/bin/python"
/nix/store/xwaw299i0iw3mlricavcng9ar9ssyvhq-lyx-2.3.0/share/lyx/scripts/svg2pdftex.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/nwsww2h72aa6040sg3yzprl9qrhkgymx-python-2.7.15/bin/python"
/nix/store/xwaw299i0iw3mlricavcng9ar9ssyvhq-lyx-2.3.0/share/lyx/scripts/svg2pstex.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/nwsww2h72aa6040sg3yzprl9qrhkgymx-python-2.7.15/bin/python"
/nix/store/xwaw299i0iw3mlricavcng9ar9ssyvhq-lyx-2.3.0/share/lyx/scripts/gnuplot2pdf.py: interpreter directive changed from "/usr/bin/python" to "/nix/store/nwsww2h72aa6040sg3yzprl9qrhkgymx-python-2.7.15/bin/python"
/nix/store/xwaw299i0iw3mlricavcng9ar9ssyvhq-lyx-2.3.0/share/lyx/scripts/listerrors: interpreter directive changed from "/usr/bin/env python" to "/nix/store/nwsww2h72aa6040sg3yzprl9qrhkgymx-python-2.7.15/bin/python"
checking for references to /build in /nix/store/xwaw299i0iw3mlricavcng9ar9ssyvhq-lyx-2.3.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/xwaw299i0iw3mlricavcng9ar9ssyvhq-lyx-2.3.0
```
