From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashplotlib: use python3Packages
Date: Fri, 03 Aug 2018 14:15:59 +0000
Message-ID: <44403.c410267256@nixpkgs.nixlore.dev>
In-Reply-To: <44403@nixpkgs.nixlore.dev>
References: <44403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44403#issuecomment-410267256
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44403&attempt_id=740007b6-5d8c-4af7-8c20-82fa1d654f73)

Attempted: bashplotlib

Partial log (click to expand)
```
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6fkzhd0nfbcqs5yza04i75y92gyn8wc3-bashplotlib-2017-10-11
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6fkzhd0nfbcqs5yza04i75y92gyn8wc3-bashplotlib-2017-10-11/lib  /nix/store/6fkzhd0nfbcqs5yza04i75y92gyn8wc3-bashplotlib-2017-10-11/bin
patching script interpreter paths in /nix/store/6fkzhd0nfbcqs5yza04i75y92gyn8wc3-bashplotlib-2017-10-11
checking for references to /build in /nix/store/6fkzhd0nfbcqs5yza04i75y92gyn8wc3-bashplotlib-2017-10-11...
wrapping `/nix/store/6fkzhd0nfbcqs5yza04i75y92gyn8wc3-bashplotlib-2017-10-11/bin/scatter'...
wrapping `/nix/store/6fkzhd0nfbcqs5yza04i75y92gyn8wc3-bashplotlib-2017-10-11/bin/hist'...
/nix/store/6fkzhd0nfbcqs5yza04i75y92gyn8wc3-bashplotlib-2017-10-11
```
