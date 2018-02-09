From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smplayer: 17.9.0 -> 18.2.2
Date: Fri, 09 Feb 2018 21:29:14 +0000
Message-ID: <34784.c364573562@nixpkgs.nixlore.dev>
In-Reply-To: <34784@nixpkgs.nixlore.dev>
References: <34784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34784#issuecomment-364573562
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34784&attempt_id=63d03326-cff7-49d5-8688-a8c7883374d8)

Partial log (click to expand)
```
shrinking /nix/store/caq5wvlrvgnqzinq4i666jnyd7d3wzq2-smplayer-18.2.0/bin/simple_web_server
shrinking /nix/store/caq5wvlrvgnqzinq4i666jnyd7d3wzq2-smplayer-18.2.0/bin/smplayer
gzipping man pages under /nix/store/caq5wvlrvgnqzinq4i666jnyd7d3wzq2-smplayer-18.2.0/share/man/
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/caq5wvlrvgnqzinq4i666jnyd7d3wzq2-smplayer-18.2.0/bin 
patching script interpreter paths in /nix/store/caq5wvlrvgnqzinq4i666jnyd7d3wzq2-smplayer-18.2.0
checking for references to /tmp/nix-build-smplayer-18.2.0.drv-0 in /nix/store/caq5wvlrvgnqzinq4i666jnyd7d3wzq2-smplayer-18.2.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/caq5wvlrvgnqzinq4i666jnyd7d3wzq2-smplayer-18.2.0
```
