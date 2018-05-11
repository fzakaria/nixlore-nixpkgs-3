From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.8.929 -> 0.8.953
Date: Fri, 11 May 2018 13:53:03 +0000
Message-ID: <40349.c388370220@nixpkgs.nixlore.dev>
In-Reply-To: <40349@nixpkgs.nixlore.dev>
References: <40349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40349#issuecomment-388370220
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40349&attempt_id=a80652c6-9b3b-4612-921c-f0696840b867)

Attempted: jackett

Partial log (click to expand)
```
installing
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zqwi1k7xd1i1m9wgw8lzrbrqwyixmmwn-jackett-0.8.953/bin
patching script interpreter paths in /nix/store/zqwi1k7xd1i1m9wgw8lzrbrqwyixmmwn-jackett-0.8.953
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/zqwi1k7xd1i1m9wgw8lzrbrqwyixmmwn-jackett-0.8.953/share/jackett-0.8.953/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/zqwi1k7xd1i1m9wgw8lzrbrqwyixmmwn-jackett-0.8.953
```
