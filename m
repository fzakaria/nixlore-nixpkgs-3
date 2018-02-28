From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tulip: 4.9.0 -> 5.1.0
Date: Wed, 28 Feb 2018 06:11:19 +0000
Message-ID: <36071.c369133085@nixpkgs.nixlore.dev>
In-Reply-To: <36071@nixpkgs.nixlore.dev>
References: <36071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36071#issuecomment-369133085
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36071&attempt_id=1dcad9f4-f838-45da-881d-548fcb3e385a)

Partial log (click to expand)
```
shrinking /nix/store/z17wdp6l55y3b18875c9zj2pw1lywrqd-tulip-5.1.0/lib/libtulip-ogdf-5.1.so
shrinking /nix/store/z17wdp6l55y3b18875c9zj2pw1lywrqd-tulip-5.1.0/nix/store/z17wdp6l55y3b18875c9zj2pw1lywrqd-tulip-5.1.0/lib/tulip/python/tulip/native/_tulip.so
shrinking /nix/store/z17wdp6l55y3b18875c9zj2pw1lywrqd-tulip-5.1.0/nix/store/z17wdp6l55y3b18875c9zj2pw1lywrqd-tulip-5.1.0/lib/tulip/python/tulip/native/_stl.so
shrinking /nix/store/z17wdp6l55y3b18875c9zj2pw1lywrqd-tulip-5.1.0/nix/store/z17wdp6l55y3b18875c9zj2pw1lywrqd-tulip-5.1.0/lib/tulip/python/tulipsip.so
shrinking /nix/store/z17wdp6l55y3b18875c9zj2pw1lywrqd-tulip-5.1.0/nix/store/z17wdp6l55y3b18875c9zj2pw1lywrqd-tulip-5.1.0/lib/tulip/python/tulipgui/native/_tulipgui.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/z17wdp6l55y3b18875c9zj2pw1lywrqd-tulip-5.1.0/lib  /nix/store/z17wdp6l55y3b18875c9zj2pw1lywrqd-tulip-5.1.0/bin 
patching script interpreter paths in /nix/store/z17wdp6l55y3b18875c9zj2pw1lywrqd-tulip-5.1.0
/nix/store/z17wdp6l55y3b18875c9zj2pw1lywrqd-tulip-5.1.0/bin/tulip-config: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-tulip-5.1.0.drv-0 in /nix/store/z17wdp6l55y3b18875c9zj2pw1lywrqd-tulip-5.1.0...
```
