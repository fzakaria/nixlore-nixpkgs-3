From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smplayer: 17.9.0 -> 18.2.2
Date: Mon, 26 Feb 2018 18:47:33 +0000
Message-ID: <34784.c368606090@nixpkgs.nixlore.dev>
In-Reply-To: <34784@nixpkgs.nixlore.dev>
References: <34784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34784#issuecomment-368606090
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34784&attempt_id=81b28f43-602e-4f5a-8e11-ef1424752c29)

Partial log (click to expand)
```
shrinking /nix/store/sz65fp3dbk8zdmdrhil3ia1963ns5s55-smplayer-18.2.2/bin/simple_web_server
shrinking /nix/store/sz65fp3dbk8zdmdrhil3ia1963ns5s55-smplayer-18.2.2/bin/smplayer
gzipping man pages under /nix/store/sz65fp3dbk8zdmdrhil3ia1963ns5s55-smplayer-18.2.2/share/man/
strip is /nix/store/97ahf6sg6mwnl98bksrjvbp4zb4yq44n-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/sz65fp3dbk8zdmdrhil3ia1963ns5s55-smplayer-18.2.2/bin 
patching script interpreter paths in /nix/store/sz65fp3dbk8zdmdrhil3ia1963ns5s55-smplayer-18.2.2
checking for references to /tmp/nix-build-smplayer-18.2.2.drv-0 in /nix/store/sz65fp3dbk8zdmdrhil3ia1963ns5s55-smplayer-18.2.2...
postPatchMkspecs
postPatchMkspecs
/nix/store/sz65fp3dbk8zdmdrhil3ia1963ns5s55-smplayer-18.2.2
```
