From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.9.1 -> 1.10
Date: Thu, 05 Apr 2018 01:03:20 +0000
Message-ID: <38445.c378790833@nixpkgs.nixlore.dev>
In-Reply-To: <38445@nixpkgs.nixlore.dev>
References: <38445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38445#issuecomment-378790833
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38445&attempt_id=a72c29f2-3996-4b7b-a806-b3b51a6f506b)

Attempted: kubernetes

Partial log (click to expand)
```
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/imw8pp0hy7s96p8isysx6a9m0b5nq3hy-kubernetes-1.10.0-man
checking for references to /tmp/nix-build-kubernetes-1.10.0.drv-0 in /nix/store/imw8pp0hy7s96p8isysx6a9m0b5nq3hy-kubernetes-1.10.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/w12zjqh89jjgi88ylgypj1q99l64l0mh-kubernetes-1.10.0-pause
shrinking /nix/store/w12zjqh89jjgi88ylgypj1q99l64l0mh-kubernetes-1.10.0-pause/bin/pause
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/w12zjqh89jjgi88ylgypj1q99l64l0mh-kubernetes-1.10.0-pause/bin
patching script interpreter paths in /nix/store/w12zjqh89jjgi88ylgypj1q99l64l0mh-kubernetes-1.10.0-pause
checking for references to /tmp/nix-build-kubernetes-1.10.0.drv-0 in /nix/store/w12zjqh89jjgi88ylgypj1q99l64l0mh-kubernetes-1.10.0-pause...
/nix/store/qpgj30za0bxjj0fmph69zgxrvyays02s-kubernetes-1.10.0
```
