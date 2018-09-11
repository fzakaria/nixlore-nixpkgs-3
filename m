From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-vault: 4.1.0 -> 4.3.0, pass linker flag for specifying app version
Date: Tue, 11 Sep 2018 09:14:02 +0000
Message-ID: <46503.c420204749@nixpkgs.nixlore.dev>
In-Reply-To: <46503@nixpkgs.nixlore.dev>
References: <46503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46503#issuecomment-420204749
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46503&attempt_id=9dccd196-aabb-4064-bfae-fa8025878223)

Attempted: aws-vault

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/x0q3ndacvbqs1wfjaw895dyv80n2f5qa-aws-vault-4.3.0-bin
shrinking /nix/store/x0q3ndacvbqs1wfjaw895dyv80n2f5qa-aws-vault-4.3.0-bin/bin/aws-vault
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x0q3ndacvbqs1wfjaw895dyv80n2f5qa-aws-vault-4.3.0-bin/bin
patching script interpreter paths in /nix/store/x0q3ndacvbqs1wfjaw895dyv80n2f5qa-aws-vault-4.3.0-bin
checking for references to /build in /nix/store/x0q3ndacvbqs1wfjaw895dyv80n2f5qa-aws-vault-4.3.0-bin...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/x0q3ndacvbqs1wfjaw895dyv80n2f5qa-aws-vault-4.3.0-bin
```
