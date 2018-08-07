From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/certmgr: init
Date: Tue, 07 Aug 2018 09:36:25 +0000
Message-ID: <44556.rc208162951@nixpkgs.nixlore.dev>
In-Reply-To: <44556.rc207997067@nixpkgs.nixlore.dev>
References: <44556@nixpkgs.nixlore.dev> <44556.rc207997067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44556#discussion_r208162951
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/certmgr.nix b/nixos/modules/services/security/certmgr.nix
> @@ -0,0 +1,210 @@
> [...]
> +
> +    before = mkOption {
> +      default = "72h";
> +      type = types.str;
> +      description = "The interval before a certificate expires to start attempting to renew it.";
> +    };
> +
> +    interval = mkOption {

Fixed in: https://github.com/NixOS/nixpkgs/pull/44556/commits/a94946e1505852aa7d8e0e7700af74e38c38819b
