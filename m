From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvpx: 1.6.1 -> 1.7.0
Date: Fri, 23 Mar 2018 11:47:10 +0000
Message-ID: <37668.c375634204@nixpkgs.nixlore.dev>
In-Reply-To: <37668@nixpkgs.nixlore.dev>
References: <37668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37668#issuecomment-375634204
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37668&attempt_id=6354e485-b9c4-4f31-8af2-9f096cd116c7)

Attempted: ffmpeg

Partial log (click to expand)
```
make[1]: Leaving directory '/build/libass-0.14.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r2d738ij9dwjjd8mq3yn0v8v7apmvv65-libass-0.14.0
shrinking /nix/store/r2d738ij9dwjjd8mq3yn0v8v7apmvv65-libass-0.14.0/lib/libass.so.9.0.2
strip is /nix/store/ry8fzbr5myz674sif6804xvw7555m7jd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r2d738ij9dwjjd8mq3yn0v8v7apmvv65-libass-0.14.0/lib
patching script interpreter paths in /nix/store/r2d738ij9dwjjd8mq3yn0v8v7apmvv65-libass-0.14.0
checking for references to /build in /nix/store/r2d738ij9dwjjd8mq3yn0v8v7apmvv65-libass-0.14.0...
cannot build derivation '/nix/store/fm7qvbv0lmzkgxmcdahkl5cy44d3nwc9-ffmpeg-3.4.2.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/fm7qvbv0lmzkgxmcdahkl5cy44d3nwc9-ffmpeg-3.4.2.drv' failed
```
