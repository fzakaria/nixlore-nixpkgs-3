From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] elasticsearch: use 6.x as default version, remove unsupported releases
Date: Fri, 03 Aug 2018 10:11:11 +0000
Message-ID: <44389.rc207501237@nixpkgs.nixlore.dev>
In-Reply-To: <44389.rc207489613@nixpkgs.nixlore.dev>
References: <44389@nixpkgs.nixlore.dev> <44389.rc207489613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44389#discussion_r207501237
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/elasticsearch.nix b/nixos/modules/services/search/elasticsearch.nix
> @@ -58,8 +58,8 @@ in {
>  
>      package = mkOption {
>        description = "Elasticsearch package to use.";
> -      default = pkgs.elasticsearch2;
> -      defaultText = "pkgs.elasticsearch2";
> +      default = pkgs.elasticsearch;

done
