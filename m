From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.23.0 -> 0.24.0
Date: Thu, 12 Jul 2018 07:13:05 +0000
Message-ID: <43392.c404412855@nixpkgs.nixlore.dev>
In-Reply-To: <43392@nixpkgs.nixlore.dev>
References: <43392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43392#issuecomment-404412855
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43392&attempt_id=0f461029-8a91-4273-8e01-19c386898113)

Attempted: ponyc, pony-stable

Partial log (click to expand)
```
cp build/release/stable /nix/store/v8fvf5a36bwfa2s1l2ip623dja8vqpan-pony-stable-0.1.4/bin
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v8fvf5a36bwfa2s1l2ip623dja8vqpan-pony-stable-0.1.4
shrinking /nix/store/v8fvf5a36bwfa2s1l2ip623dja8vqpan-pony-stable-0.1.4/bin/stable
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v8fvf5a36bwfa2s1l2ip623dja8vqpan-pony-stable-0.1.4/bin 
patching script interpreter paths in /nix/store/v8fvf5a36bwfa2s1l2ip623dja8vqpan-pony-stable-0.1.4
checking for references to /tmp/nix-build-pony-stable-0.1.4.drv-0 in /nix/store/v8fvf5a36bwfa2s1l2ip623dja8vqpan-pony-stable-0.1.4...
/nix/store/rnivkgn4cf127l65qz93d7aqnwjhw393-ponyc-0.24.0
/nix/store/v8fvf5a36bwfa2s1l2ip623dja8vqpan-pony-stable-0.1.4
```
