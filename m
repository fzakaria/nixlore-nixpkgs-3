From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: 9.10.1 -> 9.11.1
Date: Tue, 10 Apr 2018 08:25:39 +0000
Message-ID: <38641.c380017137@nixpkgs.nixlore.dev>
In-Reply-To: <38641@nixpkgs.nixlore.dev>
References: <38641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38641#issuecomment-380017137
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38641&attempt_id=78339e5f-2262-4109-a698-162afb6344fb)

Attempted: nodejs-slim-9_x

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/1ldw44a4qpawywwvq5qv9zms0fdipvkv-nodejs-slim-9.11.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1ldw44a4qpawywwvq5qv9zms0fdipvkv-nodejs-slim-9.11.1
shrinking /nix/store/1ldw44a4qpawywwvq5qv9zms0fdipvkv-nodejs-slim-9.11.1/bin/node
gzipping man pages under /nix/store/1ldw44a4qpawywwvq5qv9zms0fdipvkv-nodejs-slim-9.11.1/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1ldw44a4qpawywwvq5qv9zms0fdipvkv-nodejs-slim-9.11.1/bin
patching script interpreter paths in /nix/store/1ldw44a4qpawywwvq5qv9zms0fdipvkv-nodejs-slim-9.11.1
checking for references to /build in /nix/store/1ldw44a4qpawywwvq5qv9zms0fdipvkv-nodejs-slim-9.11.1...
/nix/store/1ldw44a4qpawywwvq5qv9zms0fdipvkv-nodejs-slim-9.11.1
```
