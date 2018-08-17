From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gegl_0_4: 0.4.4 -> 0.4.6
Date: Fri, 17 Aug 2018 09:57:17 +0000
Message-ID: <45227.c413817901@nixpkgs.nixlore.dev>
In-Reply-To: <45227@nixpkgs.nixlore.dev>
References: <45227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45227#issuecomment-413817901
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45227&attempt_id=f4aad374-dfee-427a-8449-75d08d58af1f)

Attempted: gegl_0_4

Partial log (click to expand)
```
shrinking /nix/store/42qf970f450qrgp5ph15ainz7f0vqxvg-gegl-0.4.6/lib/gegl-0.4/seamless-clone.so
shrinking /nix/store/42qf970f450qrgp5ph15ainz7f0vqxvg-gegl-0.4.6/lib/gegl-0.4/seamless-clone-compose.so
shrinking /nix/store/42qf970f450qrgp5ph15ainz7f0vqxvg-gegl-0.4.6/lib/gegl-0.4/npd.so
shrinking /nix/store/42qf970f450qrgp5ph15ainz7f0vqxvg-gegl-0.4.6/lib/gegl-0.4/png-save.so
shrinking /nix/store/42qf970f450qrgp5ph15ainz7f0vqxvg-gegl-0.4.6/lib/gegl-0.4/tiff-load.so
shrinking /nix/store/42qf970f450qrgp5ph15ainz7f0vqxvg-gegl-0.4.6/lib/gegl-0.4/transformops.so
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/42qf970f450qrgp5ph15ainz7f0vqxvg-gegl-0.4.6/lib  /nix/store/42qf970f450qrgp5ph15ainz7f0vqxvg-gegl-0.4.6/bin
patching script interpreter paths in /nix/store/42qf970f450qrgp5ph15ainz7f0vqxvg-gegl-0.4.6
checking for references to /build in /nix/store/42qf970f450qrgp5ph15ainz7f0vqxvg-gegl-0.4.6...
```
