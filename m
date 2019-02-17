From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/icingaweb2: Init the module
Date: Sun, 17 Feb 2019 19:01:18 +0000
Message-ID: <55957.rc257518195@nixpkgs.nixlore.dev>
In-Reply-To: <55957.rc257516686@nixpkgs.nixlore.dev>
References: <55957@nixpkgs.nixlore.dev> <55957.rc257516686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55957#discussion_r257518195
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/icingaweb2/icingaweb2.nix b/nixos/modules/services/web-apps/icingaweb2/icingaweb2.nix
> @@ -0,0 +1,626 @@
> [...]
> +
> +          ldapTimeout = mkOption {
> +            type = ints.positive;
> +            default = 5;
> +            description = "Connection timeout for every LDAP connection";
> +          };
> +
> +          sshPrivateKey = mkOption {

Oh, sorry. I see it says "path to private key" now. I missed that in the description.
