From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-vault: 4.1.0 -> 4.3.0, pass linker flag for specifying app version
Date: Tue, 11 Sep 2018 09:14:22 +0000
Message-ID: <46503.c420204853@nixpkgs.nixlore.dev>
In-Reply-To: <46503@nixpkgs.nixlore.dev>
References: <46503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46503#issuecomment-420204853
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46503&attempt_id=d5edd6dc-cb40-40ea-be7e-e2aa537c4949)

Attempted: aws-vault

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rfr19y9zmxwxj44m6lknma85lx5pipcx-aws-vault-4.3.0-bin
shrinking /nix/store/rfr19y9zmxwxj44m6lknma85lx5pipcx-aws-vault-4.3.0-bin/bin/aws-vault
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rfr19y9zmxwxj44m6lknma85lx5pipcx-aws-vault-4.3.0-bin/bin
patching script interpreter paths in /nix/store/rfr19y9zmxwxj44m6lknma85lx5pipcx-aws-vault-4.3.0-bin
checking for references to /build in /nix/store/rfr19y9zmxwxj44m6lknma85lx5pipcx-aws-vault-4.3.0-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/rfr19y9zmxwxj44m6lknma85lx5pipcx-aws-vault-4.3.0-bin
```
