From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: 1.10.0 -> 1.10.3
Date: Sat, 31 Mar 2018 13:56:03 +0000
Message-ID: <38202.c377694807@nixpkgs.nixlore.dev>
In-Reply-To: <38202@nixpkgs.nixlore.dev>
References: <38202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38202#issuecomment-377694807
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38202&attempt_id=321dcd97-4a03-46e8-adfe-42c9742395e3)

Attempted: libinput

Partial log (click to expand)
```
/nix/store/6akzynwv37qig6nljxp3f45z1dg1083w-libinput-1.10.3/libexec/libinput/libinput-measure-trackpoint-range: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/33v7rg3qmwfj3smvhna5634n7x286wl6-python3-3.6.5/bin/python3"
/nix/store/6akzynwv37qig6nljxp3f45z1dg1083w-libinput-1.10.3/bin/libinput-list-devices: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/6akzynwv37qig6nljxp3f45z1dg1083w-libinput-1.10.3/bin/libinput-debug-events: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/6akzynwv37qig6nljxp3f45z1dg1083w-libinput-1.10.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/bjawln1fa2sfx8p91bc8kwvlfg14ja6v-libinput-1.10.3-dev
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bjawln1fa2sfx8p91bc8kwvlfg14ja6v-libinput-1.10.3-dev/lib
patching script interpreter paths in /nix/store/bjawln1fa2sfx8p91bc8kwvlfg14ja6v-libinput-1.10.3-dev
checking for references to /build in /nix/store/bjawln1fa2sfx8p91bc8kwvlfg14ja6v-libinput-1.10.3-dev...
/nix/store/6akzynwv37qig6nljxp3f45z1dg1083w-libinput-1.10.3
```
