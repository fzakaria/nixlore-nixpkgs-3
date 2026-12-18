From: "friedrich" <friedrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update hans to version 2.0.0 and harden the module
Date: Fri, 18 Dec 2026 00:04:47 +0000
Message-ID: <602901.rc4971015010@nixpkgs.nixlore.dev>
In-Reply-To: <602901.rc4965451790@nixpkgs.nixlore.dev>
References: <602901@nixpkgs.nixlore.dev> <602901.rc4965451790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602901#discussion_r4971015010
X-GitHub-Login: friedrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218000447.RG_b6YGBAtcKXnl104OCbt1ARiTx4-Iidl4Qm8qXASU@z>

> diff --git a/nixos/tests/hans.nix b/nixos/tests/hans.nix
> @@ -0,0 +1,45 @@
> [...]
> +        enable = true;
> +        network = "10.1.2.0";
> +        respondToPings = true;
> +        inherit passwordFile;
> +      };
> +    };
> +
> +    client = {

Added.
