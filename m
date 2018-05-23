From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.8.997 -> 0.8.1014
Date: Wed, 23 May 2018 06:52:35 +0000
Message-ID: <40966.c391239973@nixpkgs.nixlore.dev>
In-Reply-To: <40966@nixpkgs.nixlore.dev>
References: <40966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40966#issuecomment-391239973
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40966&attempt_id=11b3b0fc-b031-4411-a4ec-39bd717b4ae7)

Attempted: jackett

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/inl0y2lazga3dk8xwcl15zg8zxvn6g82-jackett-0.8.1014
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/inl0y2lazga3dk8xwcl15zg8zxvn6g82-jackett-0.8.1014/bin
patching script interpreter paths in /nix/store/inl0y2lazga3dk8xwcl15zg8zxvn6g82-jackett-0.8.1014
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/inl0y2lazga3dk8xwcl15zg8zxvn6g82-jackett-0.8.1014/share/jackett-0.8.1014/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/inl0y2lazga3dk8xwcl15zg8zxvn6g82-jackett-0.8.1014...
/nix/store/inl0y2lazga3dk8xwcl15zg8zxvn6g82-jackett-0.8.1014
```
