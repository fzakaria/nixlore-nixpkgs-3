From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.v4l2loopback: 0.9.1 -> 0.11.0
Date: Wed, 28 Mar 2018 20:30:32 +0000
Message-ID: <38015.c377025688@nixpkgs.nixlore.dev>
In-Reply-To: <38015@nixpkgs.nixlore.dev>
References: <38015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38015#issuecomment-377025688
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38015&attempt_id=cd96725e-c77a-4db2-bcaf-cd9d2a2b13ba)

Attempted: linuxPackages.v4l2loopback

Partial log (click to expand)
```
  INSTALL /build/source/v4l2loopback.ko
  DEPMOD  4.14.30
make[1]: Leaving directory '/nix/store/z5pcd1q81h4znzpriprjwg0gab989jsn-linux-4.14.30-dev/lib/modules/4.14.30/build'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0vz7zjapaqcjq90f70jcmr9blch9di0g-v4l2loopback-0.11.0-4.14.30
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0vz7zjapaqcjq90f70jcmr9blch9di0g-v4l2loopback-0.11.0-4.14.30/lib
patching script interpreter paths in /nix/store/0vz7zjapaqcjq90f70jcmr9blch9di0g-v4l2loopback-0.11.0-4.14.30
checking for references to /build in /nix/store/0vz7zjapaqcjq90f70jcmr9blch9di0g-v4l2loopback-0.11.0-4.14.30...
/nix/store/0vz7zjapaqcjq90f70jcmr9blch9di0g-v4l2loopback-0.11.0-4.14.30
```
