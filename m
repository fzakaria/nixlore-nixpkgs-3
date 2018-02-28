From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencpn: 4.2.0 -> 4.8.2
Date: Wed, 28 Feb 2018 03:04:27 +0000
Message-ID: <35932.c369105963@nixpkgs.nixlore.dev>
In-Reply-To: <35932@nixpkgs.nixlore.dev>
References: <35932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35932#issuecomment-369105963
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35932&attempt_id=6ba10c05-f10e-4a14-b46b-047ef4658375)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/rx2zdc2i670vi31vb9bvlcb748h0b8bj-opencpn-4.8.2
shrinking /nix/store/rx2zdc2i670vi31vb9bvlcb748h0b8bj-opencpn-4.8.2/bin/opencpn
shrinking /nix/store/rx2zdc2i670vi31vb9bvlcb748h0b8bj-opencpn-4.8.2/lib/opencpn/libgrib_pi.so
shrinking /nix/store/rx2zdc2i670vi31vb9bvlcb748h0b8bj-opencpn-4.8.2/lib/opencpn/libchartdldr_pi.so
shrinking /nix/store/rx2zdc2i670vi31vb9bvlcb748h0b8bj-opencpn-4.8.2/lib/opencpn/libdashboard_pi.so
shrinking /nix/store/rx2zdc2i670vi31vb9bvlcb748h0b8bj-opencpn-4.8.2/lib/opencpn/libwmm_pi.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rx2zdc2i670vi31vb9bvlcb748h0b8bj-opencpn-4.8.2/lib  /nix/store/rx2zdc2i670vi31vb9bvlcb748h0b8bj-opencpn-4.8.2/bin 
patching script interpreter paths in /nix/store/rx2zdc2i670vi31vb9bvlcb748h0b8bj-opencpn-4.8.2
checking for references to /tmp/nix-build-opencpn-4.8.2.drv-0 in /nix/store/rx2zdc2i670vi31vb9bvlcb748h0b8bj-opencpn-4.8.2...
```
