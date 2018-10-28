From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmt: minor refactor
Date: Sun, 28 Oct 2018 15:45:02 +0000
Message-ID: <49329.c433716768@nixpkgs.nixlore.dev>
In-Reply-To: <49329@nixpkgs.nixlore.dev>
References: <49329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49329#issuecomment-433716768
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49329&attempt_id=88312864-a505-4e61-a8ba-9b4b6ebd367d)

Attempted: fmt

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y37qw5m18isgc9rb08lshxiph4jmmv2f-fmt-5.2.1/lib
patching script interpreter paths in /nix/store/y37qw5m18isgc9rb08lshxiph4jmmv2f-fmt-5.2.1
checking for references to /build in /nix/store/y37qw5m18isgc9rb08lshxiph4jmmv2f-fmt-5.2.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/idxrcm2d9c625madh5bd1v68xijgkk1p-fmt-5.2.1-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/idxrcm2d9c625madh5bd1v68xijgkk1p-fmt-5.2.1-dev/lib
patching script interpreter paths in /nix/store/idxrcm2d9c625madh5bd1v68xijgkk1p-fmt-5.2.1-dev
checking for references to /build in /nix/store/idxrcm2d9c625madh5bd1v68xijgkk1p-fmt-5.2.1-dev...
/nix/store/y37qw5m18isgc9rb08lshxiph4jmmv2f-fmt-5.2.1
```
