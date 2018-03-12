From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: Fix #30902
Date: Mon, 12 Mar 2018 22:57:58 +0000
Message-ID: <34444.c372490279@nixpkgs.nixlore.dev>
In-Reply-To: <34444@nixpkgs.nixlore.dev>
References: <34444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34444#issuecomment-372490279
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34444&attempt_id=fc6786b7-6352-4c89-8168-00c3f42a8177)

Attempted: ceph, dvdisaster, nethack, pharo, pond, robo3t, stdenv

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/wxgl2a8z7p62d7bb9jl0ms67sjr3i154-pharo
/nix/store/wxgl2a8z7p62d7bb9jl0ms67sjr3i154-pharo/bin/pharo: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-pharo.drv-0 in /nix/store/wxgl2a8z7p62d7bb9jl0ms67sjr3i154-pharo...
/nix/store/rr6qrrkiplwgaa996mwb50kayvnrq82w-ceph-12.2.2-dev
/nix/store/m8zp5j6k9528675rq6mxg7lpks3q8qhw-dvdisaster-0.79.5
/nix/store/v237i597wfqd7ga9696202xzdrzyrgrs-nethack-3.6.0
/nix/store/wxgl2a8z7p62d7bb9jl0ms67sjr3i154-pharo
/nix/store/d5788dwp38zmlb3i2v5551ihc20wgmy6-pond-20150830-bce6e0d-bin
/nix/store/6p5ihq04y5j86lzrgz9smkvwkphmxxy3-robo3t-1.1.1
/nix/store/l3nz0167a4xhb78ldcjns5p4dwvlm1cw-stdenv
```
