From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: nginx support
Date: Wed, 26 May 2021 16:03:21 +0000
Message-ID: <84446.rc639875546@nixpkgs.nixlore.dev>
In-Reply-To: <84446.rc639234863@nixpkgs.nixlore.dev>
References: <84446@nixpkgs.nixlore.dev> <84446.rc639234863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84446#discussion_r639875546
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
> @@ -259,21 +264,49 @@ in
>    # interface
>    options = {
>      services.wordpress = mkOption {
> -      type = types.attrsOf (types.submodule siteOpts);
> -      default = {};

@eonpatapon I'm sorry I messed up the indenting in the other suggestion. Maybe you want to instead add it here to the diff gets smaller and maybe you also want to squash your commits now as the PR seems pretty ready to me.
