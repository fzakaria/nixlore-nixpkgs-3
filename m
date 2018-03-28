From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.v4l2loopback: 0.9.1 -> 0.11.0
Date: Wed, 28 Mar 2018 20:28:11 +0000
Message-ID: <38015.c377024994@nixpkgs.nixlore.dev>
In-Reply-To: <38015@nixpkgs.nixlore.dev>
References: <38015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38015#issuecomment-377024994
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38015&attempt_id=452f5237-b67d-4b61-b41c-5e2a017563f3)

Attempted: linuxPackages_latest.v4l2loopback

Partial log (click to expand)
```
  INSTALL /build/source/v4l2loopback.ko
  DEPMOD  4.15.13
make[1]: Leaving directory '/nix/store/3aa0s3zwxxhcjhn4gvlhzblb2ca6gm12-linux-4.15.13-dev/lib/modules/4.15.13/build'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c6pi3r5jml148r0q08p5ibrv98qjfg7r-v4l2loopback-0.11.0-4.15.13
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/c6pi3r5jml148r0q08p5ibrv98qjfg7r-v4l2loopback-0.11.0-4.15.13/lib
patching script interpreter paths in /nix/store/c6pi3r5jml148r0q08p5ibrv98qjfg7r-v4l2loopback-0.11.0-4.15.13
checking for references to /build in /nix/store/c6pi3r5jml148r0q08p5ibrv98qjfg7r-v4l2loopback-0.11.0-4.15.13...
/nix/store/c6pi3r5jml148r0q08p5ibrv98qjfg7r-v4l2loopback-0.11.0-4.15.13
```
