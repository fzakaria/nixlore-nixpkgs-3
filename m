From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] networkmanager: 1.12.2 -> 1.14.4
Date: Wed, 28 Nov 2018 08:46:03 +0000
Message-ID: <51122.c442366250@nixpkgs.nixlore.dev>
In-Reply-To: <51122@nixpkgs.nixlore.dev>
References: <51122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51122#issuecomment-442366250
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51122&attempt_id=246c0799-aa81-4fdf-b709-1ed06fa48b4e)

Attempted: networkmanager

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/7s46pry71zf3jxcgcayzhi0j0yx8dhsw-network-manager-1.14.4/lib  /nix/store/7s46pry71zf3jxcgcayzhi0j0yx8dhsw-network-manager-1.14.4/libexec  /nix/store/7s46pry71zf3jxcgcayzhi0j0yx8dhsw-network-manager-1.14.4/bin  /nix/store/7s46pry71zf3jxcgcayzhi0j0yx8dhsw-network-manager-1.14.4/sbin
patching script interpreter paths in /nix/store/7s46pry71zf3jxcgcayzhi0j0yx8dhsw-network-manager-1.14.4
checking for references to /build/ in /nix/store/7s46pry71zf3jxcgcayzhi0j0yx8dhsw-network-manager-1.14.4...
moving /nix/store/7s46pry71zf3jxcgcayzhi0j0yx8dhsw-network-manager-1.14.4/sbin/* to /nix/store/7s46pry71zf3jxcgcayzhi0j0yx8dhsw-network-manager-1.14.4/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/4vklb755fjr4azpsf9vpmh2sjlnhax3s-network-manager-1.14.4-dev
strip is /nix/store/6yjvaipy9zffribmc4l13c7i8k19ama5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4vklb755fjr4azpsf9vpmh2sjlnhax3s-network-manager-1.14.4-dev/lib
patching script interpreter paths in /nix/store/4vklb755fjr4azpsf9vpmh2sjlnhax3s-network-manager-1.14.4-dev
checking for references to /build/ in /nix/store/4vklb755fjr4azpsf9vpmh2sjlnhax3s-network-manager-1.14.4-dev...
/nix/store/7s46pry71zf3jxcgcayzhi0j0yx8dhsw-network-manager-1.14.4
```
