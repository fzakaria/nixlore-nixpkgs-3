From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL2: do not propagate private dependencies
Date: Tue, 12 Jun 2018 23:03:46 +0000
Message-ID: <41902.c396761730@nixpkgs.nixlore.dev>
In-Reply-To: <41902@nixpkgs.nixlore.dev>
References: <41902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41902#issuecomment-396761730
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41902&attempt_id=f8d5252e-7a18-4922-8661-e9bb7f4ffe22)

Attempted: SDL2

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/0vx7gcd8wbf3fb5m1gbxaxns28hm5gz5-SDL2-2.0.8/lib
patching script interpreter paths in /nix/store/0vx7gcd8wbf3fb5m1gbxaxns28hm5gz5-SDL2-2.0.8
checking for references to /build in /nix/store/0vx7gcd8wbf3fb5m1gbxaxns28hm5gz5-SDL2-2.0.8...
shrinking RPATHs of ELF executables and libraries in /nix/store/5qizj258jvg1zn0mhd1cnmjry6vhgzim-SDL2-2.0.8-dev
strip is /nix/store/3ki967c3ij4zi1q9ycc3g1vfwr608nrb-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5qizj258jvg1zn0mhd1cnmjry6vhgzim-SDL2-2.0.8-dev/lib  /nix/store/5qizj258jvg1zn0mhd1cnmjry6vhgzim-SDL2-2.0.8-dev/bin
patching script interpreter paths in /nix/store/5qizj258jvg1zn0mhd1cnmjry6vhgzim-SDL2-2.0.8-dev
/nix/store/5qizj258jvg1zn0mhd1cnmjry6vhgzim-SDL2-2.0.8-dev/bin/sdl2-config: interpreter directive changed from "/bin/sh" to "/nix/store/252xdg4j71784qsxkq26kh97cbydn9pp-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/5qizj258jvg1zn0mhd1cnmjry6vhgzim-SDL2-2.0.8-dev...
/nix/store/0vx7gcd8wbf3fb5m1gbxaxns28hm5gz5-SDL2-2.0.8
```
