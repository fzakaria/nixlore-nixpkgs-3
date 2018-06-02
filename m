From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeronet: init at 0.6.2
Date: Sat, 02 Jun 2018 08:56:23 +0000
Message-ID: <40883.c394071427@nixpkgs.nixlore.dev>
In-Reply-To: <40883@nixpkgs.nixlore.dev>
References: <40883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40883#issuecomment-394071427
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40883&attempt_id=157aad88-8936-4564-80ac-b3c79ca7d628)

Attempted: zeronet

Partial log (click to expand)
```
Listing ./tools/tor ...
Compiling ./update.py ...
Compiling ./zeronet.py ...
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n5h2ad8jdvpvj63jh2f8ywada4cqs4b5-zeronet-0.6.2
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/n5h2ad8jdvpvj63jh2f8ywada4cqs4b5-zeronet-0.6.2
/nix/store/n5h2ad8jdvpvj63jh2f8ywada4cqs4b5-zeronet-0.6.2/share/zeronet.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/xlc7ld1xd57ha3x9mbx11c84j290va0f-python-2.7.15/bin/python2.7"
checking for references to /build in /nix/store/n5h2ad8jdvpvj63jh2f8ywada4cqs4b5-zeronet-0.6.2...
```
