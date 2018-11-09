From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.murmurhash: 0.28.0 -> 1.0.1
Date: Fri, 09 Nov 2018 06:26:40 +0000
Message-ID: <49989.c437263405@nixpkgs.nixlore.dev>
In-Reply-To: <49989@nixpkgs.nixlore.dev>
References: <49989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49989#issuecomment-437263405
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49989&attempt_id=bde4c489-a112-478b-a848-6ee440d7b1fc)

Attempted: python36Packages.murmurhash

Partial log (click to expand)
```
Successfully installed murmurhash-1.0.1
/build/murmurhash-1.0.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/17bg7nw6c8kk5hbbjxb2l51z41dpnd1q-python3.6-murmurhash-1.0.1
shrinking /nix/store/17bg7nw6c8kk5hbbjxb2l51z41dpnd1q-python3.6-murmurhash-1.0.1/lib/python3.6/site-packages/murmurhash/mrmr.cpython-36m-aarch64-linux-gnu.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/17bg7nw6c8kk5hbbjxb2l51z41dpnd1q-python3.6-murmurhash-1.0.1/lib
patching script interpreter paths in /nix/store/17bg7nw6c8kk5hbbjxb2l51z41dpnd1q-python3.6-murmurhash-1.0.1
checking for references to /build in /nix/store/17bg7nw6c8kk5hbbjxb2l51z41dpnd1q-python3.6-murmurhash-1.0.1...
/nix/store/17bg7nw6c8kk5hbbjxb2l51z41dpnd1q-python3.6-murmurhash-1.0.1
```
