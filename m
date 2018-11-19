From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyutils: 1.5.10 -> 1.6
Date: Mon, 19 Nov 2018 13:46:03 +0000
Message-ID: <50723.c439897600@nixpkgs.nixlore.dev>
In-Reply-To: <50723@nixpkgs.nixlore.dev>
References: <50723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50723#issuecomment-439897600
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50723&attempt_id=939ed46c-6a9b-439a-9190-d922aabd7411)

Attempted: keyutils

Partial log (click to expand)
```
strip is /nix/store/j13c9z0z495wxdc97if8z451x53m1j25-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c6qhj3zs50zxsbvbcswiqh4xa953mq77-keyutils-1.6-lib/lib
patching script interpreter paths in /nix/store/c6qhj3zs50zxsbvbcswiqh4xa953mq77-keyutils-1.6-lib
checking for references to /build/ in /nix/store/c6qhj3zs50zxsbvbcswiqh4xa953mq77-keyutils-1.6-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/f97dgphbfjg0m429hxsbv94w0ny8kwfm-keyutils-1.6-dev
strip is /nix/store/j13c9z0z495wxdc97if8z451x53m1j25-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f97dgphbfjg0m429hxsbv94w0ny8kwfm-keyutils-1.6-dev/lib
patching script interpreter paths in /nix/store/f97dgphbfjg0m429hxsbv94w0ny8kwfm-keyutils-1.6-dev
checking for references to /build/ in /nix/store/f97dgphbfjg0m429hxsbv94w0ny8kwfm-keyutils-1.6-dev...
/nix/store/3lijil6bkpb8n16274yh33nglfadgr7z-keyutils-1.6
```
