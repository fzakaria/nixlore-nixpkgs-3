From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bombono gcc7
Date: Sun, 28 Jan 2018 22:29:38 +0000
Message-ID: <34293.r92068295@nixpkgs.nixlore.dev>
In-Reply-To: <34293@nixpkgs.nixlore.dev>
References: <34293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34293#pullrequestreview-92068295
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34293)

Partial log (click to expand)
```
shrinking /nix/store/q0y77mwphr9bpj1nw0nx9zlk5rl1k760-bombono-1.2.4/bin/.mpeg2demux-wrapped
gzipping man pages under /nix/store/q0y77mwphr9bpj1nw0nx9zlk5rl1k760-bombono-1.2.4/share/man/
strip is /nix/store/jwz859pxqj7sl2dbwvmxkx68jp774izb-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/q0y77mwphr9bpj1nw0nx9zlk5rl1k760-bombono-1.2.4/bin
patching script interpreter paths in /nix/store/q0y77mwphr9bpj1nw0nx9zlk5rl1k760-bombono-1.2.4
/nix/store/q0y77mwphr9bpj1nw0nx9zlk5rl1k760-bombono-1.2.4/share/bombono/resources/frames/make_menu.sh: interpreter directive changed from "/bin/sh" to "/nix/store/rc78viijga8i0m4imrnqk8d1csyqr8yx-bash-4.4-p12/bin/sh"
/nix/store/q0y77mwphr9bpj1nw0nx9zlk5rl1k760-bombono-1.2.4/share/bombono/resources/scons_authoring/ADVD.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/dynp7j2rilfs54bq22i7ihv2647vrcrk-python-2.7.14/bin/python"
/nix/store/q0y77mwphr9bpj1nw0nx9zlk5rl1k760-bombono-1.2.4/share/bombono/resources/scons_authoring/menu_SConscript: interpreter directive changed from "/usr/bin/env python" to "/nix/store/dynp7j2rilfs54bq22i7ihv2647vrcrk-python-2.7.14/bin/python"
checking for references to /build in /nix/store/q0y77mwphr9bpj1nw0nx9zlk5rl1k760-bombono-1.2.4...
/nix/store/q0y77mwphr9bpj1nw0nx9zlk5rl1k760-bombono-1.2.4
```
