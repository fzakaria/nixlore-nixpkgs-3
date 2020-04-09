From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] oauth2_proxy: 3.2.0 -> 5.1.0
Date: Thu, 09 Apr 2020 16:11:10 +0000
Message-ID: <79840.rc406316392@nixpkgs.nixlore.dev>
In-Reply-To: <79840.rc406279107@nixpkgs.nixlore.dev>
References: <79840@nixpkgs.nixlore.dev> <79840.rc406279107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79840#discussion_r406316392
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/oauth2_proxy.nix b/nixos/modules/services/security/oauth2_proxy.nix
> @@ -12,7 +12,7 @@ let
>    # command-line to launch oauth2_proxy.
>    providerSpecificOptions = {
>      azure = cfg: {
> -      azure.tenant = cfg.azure.tenant;
> +      azure-tenant-string = cfg.azure.tenant;

yes, you're right, I'll fix that.
