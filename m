From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: 2017 -> 2017-final
Date: Thu, 09 Aug 2018 19:38:08 +0000
Message-ID: <40826.c411872646@nixpkgs.nixlore.dev>
In-Reply-To: <40826@nixpkgs.nixlore.dev>
References: <40826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40826#issuecomment-411872646
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40826&attempt_id=3923eb08-86d5-4a0c-b37f-45c97bfde131)

Attempted: biber

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/yydyhbq49fgm1aaiz26mq2l303bimvy7-perl5.28.0-DateTime-Format-Builder-0.81/lib
patching script interpreter paths in /nix/store/yydyhbq49fgm1aaiz26mq2l303bimvy7-perl5.28.0-DateTime-Format-Builder-0.81
checking for references to /build in /nix/store/yydyhbq49fgm1aaiz26mq2l303bimvy7-perl5.28.0-DateTime-Format-Builder-0.81...
shrinking RPATHs of ELF executables and libraries in /nix/store/2b4l9l4xc96cg905k72k2vzw7l868kyp-perl5.28.0-DateTime-Format-Builder-0.81-devdoc
gzipping man pages under /nix/store/2b4l9l4xc96cg905k72k2vzw7l868kyp-perl5.28.0-DateTime-Format-Builder-0.81-devdoc/share/man/
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/2b4l9l4xc96cg905k72k2vzw7l868kyp-perl5.28.0-DateTime-Format-Builder-0.81-devdoc
checking for references to /build in /nix/store/2b4l9l4xc96cg905k72k2vzw7l868kyp-perl5.28.0-DateTime-Format-Builder-0.81-devdoc...
cannot build derivation '/nix/store/mppi6wcz546vx59crs4rn6fwr3ln69j3-perl5.28.0-biber-2.10.drv': 4 dependencies couldn't be built
error: build of '/nix/store/mppi6wcz546vx59crs4rn6fwr3ln69j3-perl5.28.0-biber-2.10.drv' failed
```
