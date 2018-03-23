From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediainfo: 17.12 -> 18.03
Date: Fri, 23 Mar 2018 00:04:48 +0000
Message-ID: <37676.c375497056@nixpkgs.nixlore.dev>
In-Reply-To: <37676@nixpkgs.nixlore.dev>
References: <37676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37676#issuecomment-375497056
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37676&attempt_id=f271c0a6-774b-4b06-825a-9bffd9b98025)

Attempted: mediainfo

Partial log (click to expand)
```
make[1]: Nothing to be done for 'install-data-am'.
make[1]: Leaving directory '/tmp/nix-build-mediainfo-18.03.drv-0/MediaInfo/Project/GNU/CLI'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dykj39kcyb4rj6pm347q0djry1q5gh2y-mediainfo-18.03
shrinking /nix/store/dykj39kcyb4rj6pm347q0djry1q5gh2y-mediainfo-18.03/bin/mediainfo
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dykj39kcyb4rj6pm347q0djry1q5gh2y-mediainfo-18.03/bin
patching script interpreter paths in /nix/store/dykj39kcyb4rj6pm347q0djry1q5gh2y-mediainfo-18.03
checking for references to /tmp/nix-build-mediainfo-18.03.drv-0 in /nix/store/dykj39kcyb4rj6pm347q0djry1q5gh2y-mediainfo-18.03...
/nix/store/dykj39kcyb4rj6pm347q0djry1q5gh2y-mediainfo-18.03
```
