From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nagios: 4.3.4 -> 4.4.0
Date: Sun, 24 Jun 2018 03:22:10 +0000
Message-ID: <42478.c399725805@nixpkgs.nixlore.dev>
In-Reply-To: <42478@nixpkgs.nixlore.dev>
References: <42478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42478#issuecomment-399725805
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42478&attempt_id=6df84aea-a009-4a21-9fcc-99e44f224c86)

Attempted: nagios

Partial log (click to expand)
```
shrinking /nix/store/z91fmra6ni1yq0dk5v109m06lw0yxf87-nagios-4.4.0/sbin/statuswml.cgi
shrinking /nix/store/z91fmra6ni1yq0dk5v109m06lw0yxf87-nagios-4.4.0/sbin/statuswrl.cgi
shrinking /nix/store/z91fmra6ni1yq0dk5v109m06lw0yxf87-nagios-4.4.0/sbin/summary.cgi
shrinking /nix/store/z91fmra6ni1yq0dk5v109m06lw0yxf87-nagios-4.4.0/sbin/tac.cgi
shrinking /nix/store/z91fmra6ni1yq0dk5v109m06lw0yxf87-nagios-4.4.0/sbin/trends.cgi
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z91fmra6ni1yq0dk5v109m06lw0yxf87-nagios-4.4.0/bin  /nix/store/z91fmra6ni1yq0dk5v109m06lw0yxf87-nagios-4.4.0/sbin
patching script interpreter paths in /nix/store/z91fmra6ni1yq0dk5v109m06lw0yxf87-nagios-4.4.0
checking for references to /build in /nix/store/z91fmra6ni1yq0dk5v109m06lw0yxf87-nagios-4.4.0...
moving /nix/store/z91fmra6ni1yq0dk5v109m06lw0yxf87-nagios-4.4.0/sbin/* to /nix/store/z91fmra6ni1yq0dk5v109m06lw0yxf87-nagios-4.4.0/bin
```
