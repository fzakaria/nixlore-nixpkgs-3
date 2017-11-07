From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postage: replaced by pgmanage-10.0.2
Date: Tue, 07 Nov 2017 19:05:27 +0000
Message-ID: <31241.rc149471675@nixpkgs.nixlore.dev>
In-Reply-To: <31241.rc149185325@nixpkgs.nixlore.dev>
References: <31241@nixpkgs.nixlore.dev> <31241.rc149185325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31241#discussion_r149471675
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/pgmanage.nix b/nixos/modules/services/databases/pgmanage.nix
> @@ -133,10 +132,10 @@ in {
>  
>      dataRoot = mkOption {
>        type = types.str;
> -      default = "/var/lib/postage";
> +      default = "/var/lib/pgmanage";

We have `stateVersion` to cover this.
