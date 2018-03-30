From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gecode: 5.0.0 -> 6.0.0
Date: Fri, 30 Mar 2018 02:51:35 +0000
Message-ID: <38096.c377431225@nixpkgs.nixlore.dev>
In-Reply-To: <38096@nixpkgs.nixlore.dev>
References: <38096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38096#issuecomment-377431225
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38096&attempt_id=f5e19f65-54e4-4ea8-91c7-6e0ee11623c3)

Attempted: gecode

Partial log (click to expand)
```
shrinking /nix/store/39yw7af1kjv8nxb43jfmz5l3vm8czl26-gecode-6.0.0/bin/steiner
shrinking /nix/store/39yw7af1kjv8nxb43jfmz5l3vm8czl26-gecode-6.0.0/bin/queen-armies
shrinking /nix/store/39yw7af1kjv8nxb43jfmz5l3vm8czl26-gecode-6.0.0/bin/cartesian-heart
shrinking /nix/store/39yw7af1kjv8nxb43jfmz5l3vm8czl26-gecode-6.0.0/bin/descartes-folium
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/39yw7af1kjv8nxb43jfmz5l3vm8czl26-gecode-6.0.0/lib  /nix/store/39yw7af1kjv8nxb43jfmz5l3vm8czl26-gecode-6.0.0/bin
patching script interpreter paths in /nix/store/39yw7af1kjv8nxb43jfmz5l3vm8czl26-gecode-6.0.0
/nix/store/39yw7af1kjv8nxb43jfmz5l3vm8czl26-gecode-6.0.0/bin/mzn-gecode: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/39yw7af1kjv8nxb43jfmz5l3vm8czl26-gecode-6.0.0...
/nix/store/39yw7af1kjv8nxb43jfmz5l3vm8czl26-gecode-6.0.0
```
