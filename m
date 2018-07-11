From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heptio-ark: 0.7.1 -> 0.9.0
Date: Wed, 11 Jul 2018 20:18:47 +0000
Message-ID: <43381.c404296918@nixpkgs.nixlore.dev>
In-Reply-To: <43381@nixpkgs.nixlore.dev>
References: <43381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43381#issuecomment-404296918
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43381&attempt_id=b12d45be-e440-4f94-8abf-9c643390d0c2)

Attempted: heptio-ark

Partial log (click to expand)
```
shrinking /nix/store/q5vf9h0zzybqkjx4q8b0rlixi45w1g6n-heptio-ark-0.9.0-bin/bin/ark
shrinking /nix/store/q5vf9h0zzybqkjx4q8b0rlixi45w1g6n-heptio-ark-0.9.0-bin/bin/ark-restic-restore-helper
cannot find section .dynamic
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q5vf9h0zzybqkjx4q8b0rlixi45w1g6n-heptio-ark-0.9.0-bin/bin 
patching script interpreter paths in /nix/store/q5vf9h0zzybqkjx4q8b0rlixi45w1g6n-heptio-ark-0.9.0-bin
checking for references to /tmp/nix-build-heptio-ark-0.9.0.drv-0 in /nix/store/q5vf9h0zzybqkjx4q8b0rlixi45w1g6n-heptio-ark-0.9.0-bin...
cannot find section .dynamic
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
/nix/store/q5vf9h0zzybqkjx4q8b0rlixi45w1g6n-heptio-ark-0.9.0-bin
```
