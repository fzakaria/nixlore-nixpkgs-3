From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eudev: 3.2.6 -> 3.2.7
Date: Sat, 10 Nov 2018 06:30:40 +0000
Message-ID: <50130.c437562389@nixpkgs.nixlore.dev>
In-Reply-To: <50130@nixpkgs.nixlore.dev>
References: <50130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50130#issuecomment-437562389
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50130&attempt_id=63acc3d8-6b87-48c6-a7c2-85c7b319192c)

Attempted: eudev

Partial log (click to expand)
```
shrinking /nix/store/vf539rxd5acy7r90x25yqigw4yvba2wp-eudev-3.2.7/lib/udev/cdrom_id
shrinking /nix/store/vf539rxd5acy7r90x25yqigw4yvba2wp-eudev-3.2.7/lib/libudev.so.1.6.3
shrinking /nix/store/vf539rxd5acy7r90x25yqigw4yvba2wp-eudev-3.2.7/bin/udevadm
shrinking /nix/store/vf539rxd5acy7r90x25yqigw4yvba2wp-eudev-3.2.7/sbin/udevd
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vf539rxd5acy7r90x25yqigw4yvba2wp-eudev-3.2.7/lib  /nix/store/vf539rxd5acy7r90x25yqigw4yvba2wp-eudev-3.2.7/bin  /nix/store/vf539rxd5acy7r90x25yqigw4yvba2wp-eudev-3.2.7/sbin
patching script interpreter paths in /nix/store/vf539rxd5acy7r90x25yqigw4yvba2wp-eudev-3.2.7
checking for references to /build in /nix/store/vf539rxd5acy7r90x25yqigw4yvba2wp-eudev-3.2.7...
moving /nix/store/vf539rxd5acy7r90x25yqigw4yvba2wp-eudev-3.2.7/sbin/* to /nix/store/vf539rxd5acy7r90x25yqigw4yvba2wp-eudev-3.2.7/bin
/nix/store/vf539rxd5acy7r90x25yqigw4yvba2wp-eudev-3.2.7
```
