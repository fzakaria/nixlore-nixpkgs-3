From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.8.886 -> 0.8.929
Date: Mon, 30 Apr 2018 22:13:26 +0000
Message-ID: <39763.c385544668@nixpkgs.nixlore.dev>
In-Reply-To: <39763@nixpkgs.nixlore.dev>
References: <39763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39763#issuecomment-385544668
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39763&attempt_id=62c495ce-ba2a-48f7-b05a-51a7220ba4f8)

Attempted: jackett

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/5zfami4c97mdgiw2kga88hbr050gz9nl-jackett-0.8.929
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5zfami4c97mdgiw2kga88hbr050gz9nl-jackett-0.8.929/bin
patching script interpreter paths in /nix/store/5zfami4c97mdgiw2kga88hbr050gz9nl-jackett-0.8.929
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/5zfami4c97mdgiw2kga88hbr050gz9nl-jackett-0.8.929/share/jackett-0.8.929/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/5zfami4c97mdgiw2kga88hbr050gz9nl-jackett-0.8.929...
/nix/store/5zfami4c97mdgiw2kga88hbr050gz9nl-jackett-0.8.929
```
