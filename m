From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpv: fix lua library paths and clean up
Date: Tue, 27 Feb 2018 17:19:22 +0000
Message-ID: <35885.c368955748@nixpkgs.nixlore.dev>
In-Reply-To: <35885@nixpkgs.nixlore.dev>
References: <35885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35885#issuecomment-368955748
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35885&attempt_id=1f056fda-05f8-4082-8928-a9c5a2e5bbb2)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fyyb02n68bppr74sccbv87jlifgbvgc8-mpv-0.27.0
shrinking /nix/store/fyyb02n68bppr74sccbv87jlifgbvgc8-mpv-0.27.0/bin/.mpv-wrapped
shrinking /nix/store/fyyb02n68bppr74sccbv87jlifgbvgc8-mpv-0.27.0/lib/libmpv.so.1.25.0
gzipping man pages under /nix/store/fyyb02n68bppr74sccbv87jlifgbvgc8-mpv-0.27.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fyyb02n68bppr74sccbv87jlifgbvgc8-mpv-0.27.0/lib  /nix/store/fyyb02n68bppr74sccbv87jlifgbvgc8-mpv-0.27.0/bin 
patching script interpreter paths in /nix/store/fyyb02n68bppr74sccbv87jlifgbvgc8-mpv-0.27.0
checking for references to /tmp/nix-build-mpv-0.27.0.drv-0 in /nix/store/fyyb02n68bppr74sccbv87jlifgbvgc8-mpv-0.27.0...
/nix/store/fyyb02n68bppr74sccbv87jlifgbvgc8-mpv-0.27.0
```
