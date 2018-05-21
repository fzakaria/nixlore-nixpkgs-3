From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.8.953 -> 0.8.997
Date: Mon, 21 May 2018 00:23:48 +0000
Message-ID: <40853.c390524545@nixpkgs.nixlore.dev>
In-Reply-To: <40853@nixpkgs.nixlore.dev>
References: <40853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40853#issuecomment-390524545
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40853&attempt_id=c25e7080-5ec8-4987-886c-3b010d4deea7)

Attempted: jackett

Partial log (click to expand)
```
installing
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hz0l1y2ag8rdxd5a1cy5h3a78ij9vbwk-jackett-0.8.997/bin
patching script interpreter paths in /nix/store/hz0l1y2ag8rdxd5a1cy5h3a78ij9vbwk-jackett-0.8.997
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/hz0l1y2ag8rdxd5a1cy5h3a78ij9vbwk-jackett-0.8.997/share/jackett-0.8.997/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/hz0l1y2ag8rdxd5a1cy5h3a78ij9vbwk-jackett-0.8.997
```
