From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuplot: 5.2.3 -> 5.2.4
Date: Tue, 05 Jun 2018 22:49:00 +0000
Message-ID: <41505.c394884873@nixpkgs.nixlore.dev>
In-Reply-To: <41505@nixpkgs.nixlore.dev>
References: <41505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41505#issuecomment-394884873
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41505&attempt_id=19a4f825-77c7-40b5-99b2-fc4ad4e9a3d7)

Attempted: gnuplot

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gjqv2dnsz3a4f32icmyvd20jr56acysw-gnuplot-5.2.4
shrinking /nix/store/gjqv2dnsz3a4f32icmyvd20jr56acysw-gnuplot-5.2.4/libexec/gnuplot/5.2/gnuplot_x11
shrinking /nix/store/gjqv2dnsz3a4f32icmyvd20jr56acysw-gnuplot-5.2.4/bin/.gnuplot-wrapped
gzipping man pages under /nix/store/gjqv2dnsz3a4f32icmyvd20jr56acysw-gnuplot-5.2.4/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gjqv2dnsz3a4f32icmyvd20jr56acysw-gnuplot-5.2.4/libexec  /nix/store/gjqv2dnsz3a4f32icmyvd20jr56acysw-gnuplot-5.2.4/bin
patching script interpreter paths in /nix/store/gjqv2dnsz3a4f32icmyvd20jr56acysw-gnuplot-5.2.4
checking for references to /build in /nix/store/gjqv2dnsz3a4f32icmyvd20jr56acysw-gnuplot-5.2.4...
/nix/store/gjqv2dnsz3a4f32icmyvd20jr56acysw-gnuplot-5.2.4
```
