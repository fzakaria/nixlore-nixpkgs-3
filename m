From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtools: 4.0.18 -> 4.0.19
Date: Wed, 03 Oct 2018 12:56:39 +0000
Message-ID: <47750.c426627360@nixpkgs.nixlore.dev>
In-Reply-To: <47750@nixpkgs.nixlore.dev>
References: <47750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47750#issuecomment-426627360
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47750&attempt_id=f9864a93-9e8c-447f-90a2-99174bc874c2)

Attempted: mtools

Partial log (click to expand)
```
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vhzjywn2jh6qk5jhay1z053yw0sqq5s8-mtools-4.0.19/bin
patching script interpreter paths in /nix/store/vhzjywn2jh6qk5jhay1z053yw0sqq5s8-mtools-4.0.19
/nix/store/vhzjywn2jh6qk5jhay1z053yw0sqq5s8-mtools-4.0.19/bin/mcheck: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/vhzjywn2jh6qk5jhay1z053yw0sqq5s8-mtools-4.0.19/bin/mcomp: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/vhzjywn2jh6qk5jhay1z053yw0sqq5s8-mtools-4.0.19/bin/uz: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/vhzjywn2jh6qk5jhay1z053yw0sqq5s8-mtools-4.0.19/bin/tgz: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/vhzjywn2jh6qk5jhay1z053yw0sqq5s8-mtools-4.0.19/bin/mxtar: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/vhzjywn2jh6qk5jhay1z053yw0sqq5s8-mtools-4.0.19/bin/amuFormat.sh: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/vhzjywn2jh6qk5jhay1z053yw0sqq5s8-mtools-4.0.19
```
