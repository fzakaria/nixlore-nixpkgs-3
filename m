From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-provider-gandi: init at 0.0.1
Date: Sun, 30 Sep 2018 17:58:05 +0000
Message-ID: <47246.c425738950@nixpkgs.nixlore.dev>
In-Reply-To: <47246@nixpkgs.nixlore.dev>
References: <47246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47246#issuecomment-425738950
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47246&attempt_id=d1c2fda4-05d1-4faf-8eae-4947446a5158)

Attempted: terraform-provider-gandi

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wd1660dk0k9kcp7sxki805x1r90swy40-terraform-provider-gandi-0.0.1-bin
shrinking /nix/store/wd1660dk0k9kcp7sxki805x1r90swy40-terraform-provider-gandi-0.0.1-bin/bin/terraform-provider-gandi_v0.0.1
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wd1660dk0k9kcp7sxki805x1r90swy40-terraform-provider-gandi-0.0.1-bin/bin
patching script interpreter paths in /nix/store/wd1660dk0k9kcp7sxki805x1r90swy40-terraform-provider-gandi-0.0.1-bin
checking for references to /build in /nix/store/wd1660dk0k9kcp7sxki805x1r90swy40-terraform-provider-gandi-0.0.1-bin...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/wd1660dk0k9kcp7sxki805x1r90swy40-terraform-provider-gandi-0.0.1-bin
```
