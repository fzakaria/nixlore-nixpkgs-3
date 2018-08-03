From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terraform: update providers
Date: Fri, 03 Aug 2018 23:13:28 +0000
Message-ID: <44430.c410398739@nixpkgs.nixlore.dev>
In-Reply-To: <44430@nixpkgs.nixlore.dev>
References: <44430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44430#issuecomment-410398739
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44430&attempt_id=b38642fb-a190-4f11-aa68-53464c16caa4)

Attempted: terraform

The following builds were skipped because they don't evaluate on x86_64-darwin: terraform-provider-libvirt

Partial log (click to expand)
```
a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


/nix/store/q20hs348cl1nx2vlj3dbkq0mf40bcrrg-terraform-0.11.7-bin
```
