From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs-slim-10_x: 10.12.0 -> 11.2.0
Date: Mon, 19 Nov 2018 06:51:13 +0000
Message-ID: <50677.c439788872@nixpkgs.nixlore.dev>
In-Reply-To: <50677@nixpkgs.nixlore.dev>
References: <50677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50677#issuecomment-439788872
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50677&attempt_id=238f0306-a339-4a21-8bc3-836877e33ecf)

Attempted: nodejs-slim-10_x

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/mgc7ql6iq8nlvhc674p2jjwiqwv9r7bw-nodejs-slim-11.2.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mgc7ql6iq8nlvhc674p2jjwiqwv9r7bw-nodejs-slim-11.2.0
shrinking /nix/store/mgc7ql6iq8nlvhc674p2jjwiqwv9r7bw-nodejs-slim-11.2.0/bin/node
gzipping man pages under /nix/store/mgc7ql6iq8nlvhc674p2jjwiqwv9r7bw-nodejs-slim-11.2.0/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mgc7ql6iq8nlvhc674p2jjwiqwv9r7bw-nodejs-slim-11.2.0/bin
patching script interpreter paths in /nix/store/mgc7ql6iq8nlvhc674p2jjwiqwv9r7bw-nodejs-slim-11.2.0
checking for references to /build in /nix/store/mgc7ql6iq8nlvhc674p2jjwiqwv9r7bw-nodejs-slim-11.2.0...
/nix/store/mgc7ql6iq8nlvhc674p2jjwiqwv9r7bw-nodejs-slim-11.2.0
```
