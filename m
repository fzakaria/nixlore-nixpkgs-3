From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware: add udev rules for Ledger Nano S
Date: Thu, 25 Oct 2018 20:18:02 +0000
Message-ID: <49106.rc228319867@nixpkgs.nixlore.dev>
In-Reply-To: <49106.patch.cbd08f635c87@nixpkgs.nixlore.dev>
References: <49106@nixpkgs.nixlore.dev> <49106.patch.cbd08f635c87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49106#discussion_r228319867
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/ledger-nano-s.nix b/nixos/modules/hardware/ledger-nano-s.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +{
> +  options.hardware.ledger-nano-s = {
> +    enable = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Enables udev rules for Ledger Nano S devices (https://www.ledger.com/products/ledger-nano-s).

Would be nice for the link to be a real link:
```suggestion
        Enables udev rules for Ledger Nano S devices
        (<link xlink:href="https://www.ledger.com/products/ledger-nano-s"/>).
```
