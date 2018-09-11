From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scs: Fix darwin build
Date: Tue, 11 Sep 2018 23:02:15 +0000
Message-ID: <46551.c420454904@nixpkgs.nixlore.dev>
In-Reply-To: <46551@nixpkgs.nixlore.dev>
References: <46551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46551#issuecomment-420454904
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46551&attempt_id=359a2176-f231-40e5-a275-d74f711e5aac)

Attempted: scs

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nyk0gcd2r00fgcfh567d39y9bwfrdf2w-scs-2.0.2
shrinking /nix/store/nyk0gcd2r00fgcfh567d39y9bwfrdf2w-scs-2.0.2/lib/libscsindir.so
shrinking /nix/store/nyk0gcd2r00fgcfh567d39y9bwfrdf2w-scs-2.0.2/lib/libscsdir.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nyk0gcd2r00fgcfh567d39y9bwfrdf2w-scs-2.0.2/lib
patching script interpreter paths in /nix/store/nyk0gcd2r00fgcfh567d39y9bwfrdf2w-scs-2.0.2
checking for references to /build in /nix/store/nyk0gcd2r00fgcfh567d39y9bwfrdf2w-scs-2.0.2...
/nix/store/nyk0gcd2r00fgcfh567d39y9bwfrdf2w-scs-2.0.2
```
