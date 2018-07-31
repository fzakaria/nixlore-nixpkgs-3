From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: add lcms2 support
Date: Tue, 31 Jul 2018 23:16:26 +0000
Message-ID: <44243.c409398182@nixpkgs.nixlore.dev>
In-Reply-To: <44243@nixpkgs.nixlore.dev>
References: <44243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44243#issuecomment-409398182
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44243&attempt_id=94671fe6-7984-4d85-b09a-1eb3cb46b471)

Attempted: mpv

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q2rqskd8kgms7h1i1k0790ngybvc3yc5-mpv-0.29.0
shrinking /nix/store/q2rqskd8kgms7h1i1k0790ngybvc3yc5-mpv-0.29.0/lib/libmpv.so.1.101.0
shrinking /nix/store/q2rqskd8kgms7h1i1k0790ngybvc3yc5-mpv-0.29.0/bin/.mpv-wrapped
gzipping man pages under /nix/store/q2rqskd8kgms7h1i1k0790ngybvc3yc5-mpv-0.29.0/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q2rqskd8kgms7h1i1k0790ngybvc3yc5-mpv-0.29.0/lib  /nix/store/q2rqskd8kgms7h1i1k0790ngybvc3yc5-mpv-0.29.0/bin
patching script interpreter paths in /nix/store/q2rqskd8kgms7h1i1k0790ngybvc3yc5-mpv-0.29.0
checking for references to /build in /nix/store/q2rqskd8kgms7h1i1k0790ngybvc3yc5-mpv-0.29.0...
/nix/store/q2rqskd8kgms7h1i1k0790ngybvc3yc5-mpv-0.29.0
```
