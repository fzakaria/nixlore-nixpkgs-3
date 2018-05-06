From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mkcast: drop and replace with `xscast`
Date: Sun, 06 May 2018 09:07:22 +0000
Message-ID: <40026.c386865059@nixpkgs.nixlore.dev>
In-Reply-To: <40026@nixpkgs.nixlore.dev>
References: <40026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40026#issuecomment-386865059
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40026&attempt_id=711703d3-4d9c-49df-8610-5f275b894a8f)

Attempted: xscast

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/wg02jyg8z74sdib48jvwrpc4427f4sq2-xscast-unstable-2016-07-26/bin
/nix/store/wg02jyg8z74sdib48jvwrpc4427f4sq2-xscast-unstable-2016-07-26/bin/xscast: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wg02jyg8z74sdib48jvwrpc4427f4sq2-xscast-unstable-2016-07-26
gzipping man pages under /nix/store/wg02jyg8z74sdib48jvwrpc4427f4sq2-xscast-unstable-2016-07-26/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wg02jyg8z74sdib48jvwrpc4427f4sq2-xscast-unstable-2016-07-26/bin
patching script interpreter paths in /nix/store/wg02jyg8z74sdib48jvwrpc4427f4sq2-xscast-unstable-2016-07-26
checking for references to /build in /nix/store/wg02jyg8z74sdib48jvwrpc4427f4sq2-xscast-unstable-2016-07-26...
/nix/store/wg02jyg8z74sdib48jvwrpc4427f4sq2-xscast-unstable-2016-07-26
```
