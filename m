From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update: easyjson, hydron, meguca, nodePackages: meguca; Improve: quicktemplate
Date: Thu, 02 Aug 2018 22:25:20 +0000
Message-ID: <43792.rc207393488@nixpkgs.nixlore.dev>
In-Reply-To: <43792.rc207376992@nixpkgs.nixlore.dev>
References: <43792@nixpkgs.nixlore.dev> <43792.rc207376992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43792#discussion_r207393488
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/meguca.nix b/nixos/modules/services/web-servers/meguca.nix
> @@ -1,65 +1,72 @@
> [...]
>    options.services.meguca = {
>      enable = mkEnableOption "meguca";
>  
> -    baseDir = mkOption {
> +    dataDir = mkOption {
>        type = types.path;
> -      default = "/run/meguca";
> +      default = "/var/lib/meguca";

Oh haha, I see, never mind then
