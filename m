From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/iwd: add `networks` and `interfaces` option
Date: Tue, 28 Jul 2020 14:53:03 +0000
Message-ID: <75800.c665088016@nixpkgs.nixlore.dev>
In-Reply-To: <75800@nixpkgs.nixlore.dev>
References: <75800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75800#issuecomment-665088016
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's unfortunately quite hacky:
> 
> ```nix
> {
>   disabledModules = [ "services/networking/iwd.nix" ];
>   imports = [ /path/to/git/checkout/of/this/branch/nixos/modules/services/networking/iwd.nix ];
> }
> ```

This does not apply `iwd` package update though.
