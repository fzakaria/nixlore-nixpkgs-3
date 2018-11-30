From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Add premake & imake setup hook
Date: Fri, 30 Nov 2018 01:24:13 +0000
Message-ID: <51205.c443056449@nixpkgs.nixlore.dev>
In-Reply-To: <51205@nixpkgs.nixlore.dev>
References: <51205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51205#issuecomment-443056449
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51205&attempt_id=fd721c0f-a852-4a7c-b7a1-4d4f67df71f3)

Attempted: bootil, oneko, xcruiser, xxkb, xearth, larswm, xautolock, x2x, xbrightness, xvkbd, xzoom, transfig, vncrec, nas, tightvnc, tkgate, R

The following builds were skipped because they don't evaluate on aarch64-linux: yojimbo, distrho, gmad, otfcc, tome4, xmove, xsnow, x11-ssh-askpass, ssvnc

Partial log (click to expand)
```
shrinking /nix/store/kcigda63h21q5iw39r706b6izsmww3cq-R-3.5.1/lib/R/modules/internet.so
shrinking /nix/store/kcigda63h21q5iw39r706b6izsmww3cq-R-3.5.1/lib/R/lib/libR.so
shrinking /nix/store/kcigda63h21q5iw39r706b6izsmww3cq-R-3.5.1/lib/R/bin/exec/R
shrinking /nix/store/kcigda63h21q5iw39r706b6izsmww3cq-R-3.5.1/lib/R/bin/Rscript
gzipping man pages under /nix/store/kcigda63h21q5iw39r706b6izsmww3cq-R-3.5.1/share/man/
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kcigda63h21q5iw39r706b6izsmww3cq-R-3.5.1/lib  /nix/store/kcigda63h21q5iw39r706b6izsmww3cq-R-3.5.1/bin
patching script interpreter paths in /nix/store/kcigda63h21q5iw39r706b6izsmww3cq-R-3.5.1
checking for references to /build in /nix/store/kcigda63h21q5iw39r706b6izsmww3cq-R-3.5.1...
error: build of '/nix/store/1jfvi3ahcqcywdqxzgx9fn4cy66lg4p5-tightvnc-1.3.10.drv', '/nix/store/5zl6f7hvbg1zrj1zivm9nhld4k7ly1jf-bootil-unstable-2015-12-17.drv', '/nix/store/6jamqs56wn6fzw2xwjc5n72x9g1kw7bk-tkgate-1.8.7.drv', '/nix/store/70zs60ar3lzp4jj0l6j2j05wrkx1kxq5-vncrec-0.2.drv', '/nix/store/brpr83gfi21gm34xi4ip5iw7qrdqh9v8-xbrightness-0.3-mika-akk.drv', '/nix/store/c1hv5jgj1yv1z3gy7a8s1lzvgv08z8kn-xautolock-2.2.drv', '/nix/store/gwpaxjvbq1j5dkjwq7dmz59adhzvqwgx-oneko-1.2.5.drv', '/nix/store/j743k6j1ygl9xw7vlzcs6a76swrlz7mq-x2x-1.27.drv', '/nix/store/mq2687i3p199ychqsj6241xrg4c4i4wl-larswm-7.5.3.drv', '/nix/store/n9wa9jc964y6kgcmz4453zs82yg5wcyj-xzoom-0.3.24.drv', '/nix/store/nmaca3va1xpj5sx1901ja5n8bjsfnrxy-transfig-3.2.4.drv', '/nix/store/pbrczkwgdisbaai7rlpizyi32k0ivzs3-xearth-1.1.drv', '/nix/store/ph0afircl13ph6fpip5ym3xn64i5vv78-xxkb-1.11.1.drv', '/nix/store/y0l335k7g733w1c9q4jmc3z6qvy9pqc3-xcruiser-0.30.drv', '/nix/store/yd22b0rlidnf4w8fby831ln76ly18lhp-xvkbd-3.9.drv' failed
```
