From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcm: init at 201710
Date: Wed, 14 Mar 2018 20:17:24 +0000
Message-ID: <36928.c373160193@nixpkgs.nixlore.dev>
In-Reply-To: <36928@nixpkgs.nixlore.dev>
References: <36928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36928#issuecomment-373160193
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36928&attempt_id=02730dc5-bcd5-4a3a-8f5b-b87c28a2f11e)

Attempted: pcm

Partial log (click to expand)
```
shrinking /nix/store/cqsi9jbsins0s9g9w88h8796g5xdwpv7-pcm-201710/bin/pcm-sensor.x
shrinking /nix/store/cqsi9jbsins0s9g9w88h8796g5xdwpv7-pcm-201710/bin/pcm.x
shrinking /nix/store/cqsi9jbsins0s9g9w88h8796g5xdwpv7-pcm-201710/bin/pcm-power.x
shrinking /nix/store/cqsi9jbsins0s9g9w88h8796g5xdwpv7-pcm-201710/bin/pcm-iio.x
shrinking /nix/store/cqsi9jbsins0s9g9w88h8796g5xdwpv7-pcm-201710/bin/pcm-memory.x
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cqsi9jbsins0s9g9w88h8796g5xdwpv7-pcm-201710/bin 
patching script interpreter paths in /nix/store/cqsi9jbsins0s9g9w88h8796g5xdwpv7-pcm-201710
checking for references to /tmp/nix-build-pcm-201710.drv-0 in /nix/store/cqsi9jbsins0s9g9w88h8796g5xdwpv7-pcm-201710...
/nix/store/cqsi9jbsins0s9g9w88h8796g5xdwpv7-pcm-201710
```
