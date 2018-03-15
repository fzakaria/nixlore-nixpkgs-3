From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] padthv1: 0.8.6 -> 0.9.0
Date: Thu, 15 Mar 2018 07:14:02 +0000
Message-ID: <37074.c373282847@nixpkgs.nixlore.dev>
In-Reply-To: <37074@nixpkgs.nixlore.dev>
References: <37074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37074#issuecomment-373282847
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37074&attempt_id=42b6acfd-3d95-45ae-a1aa-c9b0616a85d6)

Attempted: padthv1

Partial log (click to expand)
```
shrinking /nix/store/hwmra92c366yp6nk74clkyan2bx7hxym-padthv1-0.9.0/lib/lv2/padthv1.lv2/padthv1_ui.so
shrinking /nix/store/hwmra92c366yp6nk74clkyan2bx7hxym-padthv1-0.9.0/lib/lv2/padthv1.lv2/padthv1.so
shrinking /nix/store/hwmra92c366yp6nk74clkyan2bx7hxym-padthv1-0.9.0/lib/libpadthv1.so.0.9.0
gzipping man pages under /nix/store/hwmra92c366yp6nk74clkyan2bx7hxym-padthv1-0.9.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hwmra92c366yp6nk74clkyan2bx7hxym-padthv1-0.9.0/lib  /nix/store/hwmra92c366yp6nk74clkyan2bx7hxym-padthv1-0.9.0/bin 
patching script interpreter paths in /nix/store/hwmra92c366yp6nk74clkyan2bx7hxym-padthv1-0.9.0
checking for references to /tmp/nix-build-padthv1-0.9.0.drv-0 in /nix/store/hwmra92c366yp6nk74clkyan2bx7hxym-padthv1-0.9.0...
postPatchMkspecs
/nix/store/hwmra92c366yp6nk74clkyan2bx7hxym-padthv1-0.9.0
```
