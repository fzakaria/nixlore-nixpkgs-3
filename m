From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pet: init at 0.3.2
Date: Tue, 24 Jul 2018 17:52:26 +0000
Message-ID: <44033.c407494932@nixpkgs.nixlore.dev>
In-Reply-To: <44033@nixpkgs.nixlore.dev>
References: <44033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44033#issuecomment-407494932
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44033&attempt_id=da118da2-7446-4156-9aca-0a8b0e529fcf)

Attempted: pet

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bwx5nd8ir02nw69kcdxd11a2b6rpfh5w-pet-0.3.2-bin
shrinking /nix/store/bwx5nd8ir02nw69kcdxd11a2b6rpfh5w-pet-0.3.2-bin/bin/pet
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bwx5nd8ir02nw69kcdxd11a2b6rpfh5w-pet-0.3.2-bin/bin
patching script interpreter paths in /nix/store/bwx5nd8ir02nw69kcdxd11a2b6rpfh5w-pet-0.3.2-bin
checking for references to /build in /nix/store/bwx5nd8ir02nw69kcdxd11a2b6rpfh5w-pet-0.3.2-bin...
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
/nix/store/bwx5nd8ir02nw69kcdxd11a2b6rpfh5w-pet-0.3.2-bin
```
