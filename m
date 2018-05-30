From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] morty: init -> 0.2.0
Date: Wed, 30 May 2018 13:42:57 +0000
Message-ID: <34886.rc191772132@nixpkgs.nixlore.dev>
In-Reply-To: <34886.rc191074331@nixpkgs.nixlore.dev>
References: <34886@nixpkgs.nixlore.dev> <34886.rc191074331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34886#discussion_r191772132
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/morty.nix b/nixos/modules/services/networking/morty.nix
> @@ -0,0 +1,103 @@
> [...]
> +  };
> +
> +  ###### Service definition
> +
> +  config = mkIf config.services.morty.enable {
> +
> +    users.extraUsers.morty =
> +      { uid = config.ids.uids.morty;

Fixed this, and also updated to fresh release.
