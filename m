From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuplot: 5.2.3 -> 5.2.4
Date: Tue, 05 Jun 2018 22:26:45 +0000
Message-ID: <41505.c394880380@nixpkgs.nixlore.dev>
In-Reply-To: <41505@nixpkgs.nixlore.dev>
References: <41505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41505#issuecomment-394880380
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41505&attempt_id=8db8cf37-3d72-4d5e-900e-ca7ad7f85716)

Attempted: gnuplot

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1s5fcjgbkvp6v89bhgsxl2fs5yjp3yv4-gnuplot-5.2.4
shrinking /nix/store/1s5fcjgbkvp6v89bhgsxl2fs5yjp3yv4-gnuplot-5.2.4/bin/.gnuplot-wrapped
shrinking /nix/store/1s5fcjgbkvp6v89bhgsxl2fs5yjp3yv4-gnuplot-5.2.4/libexec/gnuplot/5.2/gnuplot_x11
gzipping man pages under /nix/store/1s5fcjgbkvp6v89bhgsxl2fs5yjp3yv4-gnuplot-5.2.4/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1s5fcjgbkvp6v89bhgsxl2fs5yjp3yv4-gnuplot-5.2.4/libexec  /nix/store/1s5fcjgbkvp6v89bhgsxl2fs5yjp3yv4-gnuplot-5.2.4/bin
patching script interpreter paths in /nix/store/1s5fcjgbkvp6v89bhgsxl2fs5yjp3yv4-gnuplot-5.2.4
checking for references to /build in /nix/store/1s5fcjgbkvp6v89bhgsxl2fs5yjp3yv4-gnuplot-5.2.4...
```
