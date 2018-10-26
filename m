From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.imageio: 1.6 -> 2.4.1
Date: Fri, 26 Oct 2018 11:49:05 +0000
Message-ID: <49147.c433381861@nixpkgs.nixlore.dev>
In-Reply-To: <49147@nixpkgs.nixlore.dev>
References: <49147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49147#issuecomment-433381861
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49147&attempt_id=7e99fd6f-05e3-43a6-831c-479f7dc643ce)

Attempted: python36Packages.imageio

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jlqlmj58m55vm9c8jpmr7zjjq7dasm1f-python3.6-imageio-2.4.1
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jlqlmj58m55vm9c8jpmr7zjjq7dasm1f-python3.6-imageio-2.4.1/lib  /nix/store/jlqlmj58m55vm9c8jpmr7zjjq7dasm1f-python3.6-imageio-2.4.1/bin
patching script interpreter paths in /nix/store/jlqlmj58m55vm9c8jpmr7zjjq7dasm1f-python3.6-imageio-2.4.1
checking for references to /build in /nix/store/jlqlmj58m55vm9c8jpmr7zjjq7dasm1f-python3.6-imageio-2.4.1...
wrapping `/nix/store/jlqlmj58m55vm9c8jpmr7zjjq7dasm1f-python3.6-imageio-2.4.1/bin/imageio_remove_bin'...
wrapping `/nix/store/jlqlmj58m55vm9c8jpmr7zjjq7dasm1f-python3.6-imageio-2.4.1/bin/imageio_download_bin'...
pytestcachePhase
/nix/store/jlqlmj58m55vm9c8jpmr7zjjq7dasm1f-python3.6-imageio-2.4.1
```
