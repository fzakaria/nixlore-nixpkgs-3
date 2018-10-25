From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signify: init at v24
Date: Thu, 25 Oct 2018 07:35:18 +0000
Message-ID: <48927.c432945980@nixpkgs.nixlore.dev>
In-Reply-To: <48927@nixpkgs.nixlore.dev>
References: <48927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48927#issuecomment-432945980
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48927&attempt_id=e72d4c7e-4ce7-4f80-93e0-a618406ef623)

Attempted: signify

Partial log (click to expand)
```
install -m 644 -t /nix/store/hkhhvqc292sdlj0gbgaqw3linlklj8bd-signify-24/share/man/man1 signify.1.gz
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hkhhvqc292sdlj0gbgaqw3linlklj8bd-signify-24
shrinking /nix/store/hkhhvqc292sdlj0gbgaqw3linlklj8bd-signify-24/bin/signify
gzipping man pages under /nix/store/hkhhvqc292sdlj0gbgaqw3linlklj8bd-signify-24/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hkhhvqc292sdlj0gbgaqw3linlklj8bd-signify-24/bin
patching script interpreter paths in /nix/store/hkhhvqc292sdlj0gbgaqw3linlklj8bd-signify-24
checking for references to /build in /nix/store/hkhhvqc292sdlj0gbgaqw3linlklj8bd-signify-24...
/nix/store/hkhhvqc292sdlj0gbgaqw3linlklj8bd-signify-24
```
