From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.8.823 -> 0.8.886
Date: Fri, 20 Apr 2018 11:16:16 +0000
Message-ID: <39220.c383065160@nixpkgs.nixlore.dev>
In-Reply-To: <39220@nixpkgs.nixlore.dev>
References: <39220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39220#issuecomment-383065160
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39220&attempt_id=0a11c6b7-99c1-4581-b6dc-a54693c79ed5)

Attempted: jackett

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/gi1iygygag1b9cb30gir6yzv0jas2612-jackett-0.8.886
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gi1iygygag1b9cb30gir6yzv0jas2612-jackett-0.8.886/bin
patching script interpreter paths in /nix/store/gi1iygygag1b9cb30gir6yzv0jas2612-jackett-0.8.886
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gi1iygygag1b9cb30gir6yzv0jas2612-jackett-0.8.886/share/jackett-0.8.886/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/gi1iygygag1b9cb30gir6yzv0jas2612-jackett-0.8.886...
/nix/store/gi1iygygag1b9cb30gir6yzv0jas2612-jackett-0.8.886
```
