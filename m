From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vips: 8.6.4 -> 8.6.5
Date: Mon, 13 Aug 2018 00:06:40 +0000
Message-ID: <44683.c412381117@nixpkgs.nixlore.dev>
In-Reply-To: <44683@nixpkgs.nixlore.dev>
References: <44683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44683#issuecomment-412381117
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44683&attempt_id=3d26bc6d-80e0-4182-9a05-ab23ba4cf897)

Attempted: nip2, vips, photoflow

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nflv5000k7hsjjw2br3fz1h0n5r9pwvi-nip2-8.3.0
shrinking /nix/store/nflv5000k7hsjjw2br3fz1h0n5r9pwvi-nip2-8.3.0/bin/nip2
gzipping man pages under /nix/store/nflv5000k7hsjjw2br3fz1h0n5r9pwvi-nip2-8.3.0/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nflv5000k7hsjjw2br3fz1h0n5r9pwvi-nip2-8.3.0/bin
patching script interpreter paths in /nix/store/nflv5000k7hsjjw2br3fz1h0n5r9pwvi-nip2-8.3.0
checking for references to /build in /nix/store/nflv5000k7hsjjw2br3fz1h0n5r9pwvi-nip2-8.3.0...
error: build of '/nix/store/s6pmzrnjljlhpm7v73wb12vssi0fj565-photoflow-unstable-2018-03-06.drv' failed
```
