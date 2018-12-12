From: "rawkode" <rawkode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bibata-cursors: 0.4.1
Date: Wed, 12 Dec 2018 14:37:14 +0000
Message-ID: <51871.rc241037704@nixpkgs.nixlore.dev>
In-Reply-To: <51871.rc240982843@nixpkgs.nixlore.dev>
References: <51871@nixpkgs.nixlore.dev> <51871.rc240982843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51871#discussion_r241037704
X-GitHub-Login: rawkode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/bibata-cursors/default.nix b/pkgs/data/icons/bibata-cursors/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "KaizIqbal";
> +    repo = "Bibata_Cursor";
> +    rev = "v${version}";
> +    sha256 = "14gvpjp4gv0m59qr8wls7xs5yjx5llldyzack5kg5cg2mzk2nsml";
> +  };
> +
> +  shellHook = ''

I think you're assuming too much knowledge of how this all works on my end. Can you propose a change and tell me why it's better, please?
