From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eztrace: 1.0.6 -> 1.1-7, fix build
Date: Mon, 24 Sep 2018 17:28:25 +0000
Message-ID: <47282.c424057669@nixpkgs.nixlore.dev>
In-Reply-To: <47282@nixpkgs.nixlore.dev>
References: <47282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47282#issuecomment-424057669
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47282&attempt_id=9d0b8ec3-044e-4631-98c1-892d59838bca)

Attempted: eztrace

Partial log (click to expand)
```
shrinking /nix/store/c7qyinxp2fs082r1ydzc8wpd4p7s2fxr-EZTrace-1.1-7/bin/otfprofile
shrinking /nix/store/c7qyinxp2fs082r1ydzc8wpd4p7s2fxr-EZTrace-1.1-7/bin/eztrace_loaded
shrinking /nix/store/c7qyinxp2fs082r1ydzc8wpd4p7s2fxr-EZTrace-1.1-7/bin/eztrace_stats
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c7qyinxp2fs082r1ydzc8wpd4p7s2fxr-EZTrace-1.1-7/lib  /nix/store/c7qyinxp2fs082r1ydzc8wpd4p7s2fxr-EZTrace-1.1-7/bin
patching script interpreter paths in /nix/store/c7qyinxp2fs082r1ydzc8wpd4p7s2fxr-EZTrace-1.1-7
/nix/store/c7qyinxp2fs082r1ydzc8wpd4p7s2fxr-EZTrace-1.1-7/bin/eztrace_cc: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/c7qyinxp2fs082r1ydzc8wpd4p7s2fxr-EZTrace-1.1-7/bin/eztrace.preload: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/c7qyinxp2fs082r1ydzc8wpd4p7s2fxr-EZTrace-1.1-7...
/nix/store/c7qyinxp2fs082r1ydzc8wpd4p7s2fxr-EZTrace-1.1-7
```
