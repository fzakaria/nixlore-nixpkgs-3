From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set: major updates
Date: Fri, 22 Jun 2018 06:48:04 +0000
Message-ID: <41894.c399339279@nixpkgs.nixlore.dev>
In-Reply-To: <41894@nixpkgs.nixlore.dev>
References: <41894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41894#issuecomment-399339279
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41894&attempt_id=0b8fe704-060a-4ecd-b7e3-258b21db3c32)

Attempted: pirate-get, python

Partial log (click to expand)
```
/build/pirate-get-0.3.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a8kigkvdr2w3h8xsl9cjw0byg2p3jnnx-pirate-get-0.3.1
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a8kigkvdr2w3h8xsl9cjw0byg2p3jnnx-pirate-get-0.3.1/lib  /nix/store/a8kigkvdr2w3h8xsl9cjw0byg2p3jnnx-pirate-get-0.3.1/bin
patching script interpreter paths in /nix/store/a8kigkvdr2w3h8xsl9cjw0byg2p3jnnx-pirate-get-0.3.1
checking for references to /build in /nix/store/a8kigkvdr2w3h8xsl9cjw0byg2p3jnnx-pirate-get-0.3.1...
wrapping `/nix/store/a8kigkvdr2w3h8xsl9cjw0byg2p3jnnx-pirate-get-0.3.1/bin/pirate-get'...
/nix/store/a8kigkvdr2w3h8xsl9cjw0byg2p3jnnx-pirate-get-0.3.1
/nix/store/fh8z4sniyv18b4jf32f3gnn862bvwc3f-python-2.7.15
```
