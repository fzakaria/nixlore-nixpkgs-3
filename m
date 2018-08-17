From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] di: 4.46 -> 4.47
Date: Fri, 17 Aug 2018 12:46:23 +0000
Message-ID: <45252.c413854267@nixpkgs.nixlore.dev>
In-Reply-To: <45252@nixpkgs.nixlore.dev>
References: <45252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45252#issuecomment-413854267
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45252&attempt_id=a645c1c5-276b-46da-aeb8-65d700df3a9f)

Attempted: di

Partial log (click to expand)
```
make[1]: Leaving directory '/build/di-4.47'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5z5djjz7bdlp9d6wcmrmiym15np5ifxz-di-4.47
shrinking /nix/store/5z5djjz7bdlp9d6wcmrmiym15np5ifxz-di-4.47/bin/di
gzipping man pages under /nix/store/5z5djjz7bdlp9d6wcmrmiym15np5ifxz-di-4.47/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5z5djjz7bdlp9d6wcmrmiym15np5ifxz-di-4.47/bin
patching script interpreter paths in /nix/store/5z5djjz7bdlp9d6wcmrmiym15np5ifxz-di-4.47
checking for references to /build in /nix/store/5z5djjz7bdlp9d6wcmrmiym15np5ifxz-di-4.47...
/nix/store/5z5djjz7bdlp9d6wcmrmiym15np5ifxz-di-4.47
```
