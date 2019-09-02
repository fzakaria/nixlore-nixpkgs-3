From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Mon, 02 Sep 2019 07:13:50 +0000
Message-ID: <60788.rc319830617@nixpkgs.nixlore.dev>
In-Reply-To: <60788.rc319763899@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev> <60788.rc319763899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#discussion_r319830617
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/default.nix b/pkgs/servers/mastodon/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    name = "mastodon-gems";
> +    inherit version;
> +    gemdir = src;
> +    gemset = ./gemset.nix;
> +  };
> +
> +  mastodon-js-modules = yarn2nix-moretea.mkYarnPackage {
> +    name = "mastodon-modules";

Does yarn2nix like that?
