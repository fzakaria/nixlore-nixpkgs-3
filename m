From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.matchbox: init at 0.2.2
Date: Thu, 04 Oct 2018 12:07:13 +0000
Message-ID: <47863.c426993873@nixpkgs.nixlore.dev>
In-Reply-To: <47863@nixpkgs.nixlore.dev>
References: <47863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47863#issuecomment-426993873
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47863&attempt_id=80e8dee4-a20f-4885-9cb1-02a1a6b6b2f1)

Attempted: terraform-providers.matchbox

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2jcm3la8acy4lj8fahb55397vsrjinrc-terraform-provider-matchbox-0.2.2-bin
shrinking /nix/store/2jcm3la8acy4lj8fahb55397vsrjinrc-terraform-provider-matchbox-0.2.2-bin/bin/terraform-provider-matchbox_v0.2.2
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2jcm3la8acy4lj8fahb55397vsrjinrc-terraform-provider-matchbox-0.2.2-bin/bin
patching script interpreter paths in /nix/store/2jcm3la8acy4lj8fahb55397vsrjinrc-terraform-provider-matchbox-0.2.2-bin
checking for references to /build in /nix/store/2jcm3la8acy4lj8fahb55397vsrjinrc-terraform-provider-matchbox-0.2.2-bin...
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
/nix/store/2jcm3la8acy4lj8fahb55397vsrjinrc-terraform-provider-matchbox-0.2.2-bin
```
