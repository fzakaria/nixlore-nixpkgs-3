From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Remove legacy cross, add aliases
Date: Fri, 15 Jun 2018 22:29:25 +0000
Message-ID: <42060.rc195876138@nixpkgs.nixlore.dev>
In-Reply-To: <42060.rc195731136@nixpkgs.nixlore.dev>
References: <42060@nixpkgs.nixlore.dev> <42060.rc195731136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42060#discussion_r195876138
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -88,6 +88,19 @@ rec {
> [...]
> +      kernelArch = "arm";
> +    };
> +  };
> +
> +  avr-atmel = {
> +    config = "avr-atmel-linux-avrabi";
> +    platform = {
> +      kernelArch = "avr";

Ok hopefully it will not be needed with "none" above.
