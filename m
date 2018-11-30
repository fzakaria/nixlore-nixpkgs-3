From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wget: 1.19.5 -> 1.20
Date: Fri, 30 Nov 2018 02:32:27 +0000
Message-ID: <51262.c443069194@nixpkgs.nixlore.dev>
In-Reply-To: <51262@nixpkgs.nixlore.dev>
References: <51262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51262#issuecomment-443069194
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51262&attempt_id=9a42ec0c-aa49-44b3-81f5-03640048d53e)

Attempted: wget

Partial log (click to expand)
```
make[1]: Leaving directory '/build/wget-1.20'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z48855vvh7a05sc8zpj7qw1qaqwp27vj-wget-1.20
shrinking /nix/store/z48855vvh7a05sc8zpj7qw1qaqwp27vj-wget-1.20/bin/wget
gzipping man pages under /nix/store/z48855vvh7a05sc8zpj7qw1qaqwp27vj-wget-1.20/share/man/
strip is /nix/store/0z21vv6i3bg0p5k7pf0cg5qzv2psnpr7-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z48855vvh7a05sc8zpj7qw1qaqwp27vj-wget-1.20/bin
patching script interpreter paths in /nix/store/z48855vvh7a05sc8zpj7qw1qaqwp27vj-wget-1.20
checking for references to /build/ in /nix/store/z48855vvh7a05sc8zpj7qw1qaqwp27vj-wget-1.20...
/nix/store/z48855vvh7a05sc8zpj7qw1qaqwp27vj-wget-1.20
```
