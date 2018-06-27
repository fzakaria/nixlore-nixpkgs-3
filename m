From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pynac: 0.7.21 -> 0.7.22
Date: Wed, 27 Jun 2018 12:52:40 +0000
Message-ID: <42650.c400660820@nixpkgs.nixlore.dev>
In-Reply-To: <42650@nixpkgs.nixlore.dev>
References: <42650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42650#issuecomment-400660820
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42650&attempt_id=4f7643ff-c9c8-4d12-8c0a-b1b4b8cb07b8)

Attempted: pynac

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w0qw64z2s1w76r6d7qnkw5dph7j24js9-pynac-0.7.22
shrinking /nix/store/w0qw64z2s1w76r6d7qnkw5dph7j24js9-pynac-0.7.22/lib/libpynac.so.18.3.0
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w0qw64z2s1w76r6d7qnkw5dph7j24js9-pynac-0.7.22/lib
patching script interpreter paths in /nix/store/w0qw64z2s1w76r6d7qnkw5dph7j24js9-pynac-0.7.22
checking for references to /build in /nix/store/w0qw64z2s1w76r6d7qnkw5dph7j24js9-pynac-0.7.22...
/nix/store/w0qw64z2s1w76r6d7qnkw5dph7j24js9-pynac-0.7.22
```
