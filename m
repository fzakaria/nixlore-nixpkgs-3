From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.8.953 -> 0.8.997
Date: Mon, 21 May 2018 00:23:48 +0000
Message-ID: <40853.c390524544@nixpkgs.nixlore.dev>
In-Reply-To: <40853@nixpkgs.nixlore.dev>
References: <40853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40853#issuecomment-390524544
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40853&attempt_id=aeef3bd5-470d-47b0-8b2f-4177e1eadf14)

Attempted: jackett

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/1rbrbn9h8ll5srwpv073578fcb0y930j-jackett-0.8.997
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1rbrbn9h8ll5srwpv073578fcb0y930j-jackett-0.8.997/bin
patching script interpreter paths in /nix/store/1rbrbn9h8ll5srwpv073578fcb0y930j-jackett-0.8.997
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/1rbrbn9h8ll5srwpv073578fcb0y930j-jackett-0.8.997/share/jackett-0.8.997/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/1rbrbn9h8ll5srwpv073578fcb0y930j-jackett-0.8.997...
/nix/store/1rbrbn9h8ll5srwpv073578fcb0y930j-jackett-0.8.997
```
