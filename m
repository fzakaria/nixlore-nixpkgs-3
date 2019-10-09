From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfarranger: init at 1.3.1
Date: Wed, 09 Oct 2019 17:44:38 +0000
Message-ID: <70784.rc333145919@nixpkgs.nixlore.dev>
In-Reply-To: <70784.rc332880479@nixpkgs.nixlore.dev>
References: <70784@nixpkgs.nixlore.dev> <70784.rc332880479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70784#discussion_r333145919
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pdfarranger/default.nix b/pkgs/applications/misc/pdfarranger/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ];
> +
> +  # incompatible with wrapGAppsHook
> +  strictDeps = false;
> +
> +  doCheck = false; # no tests
> +
> +  meta = with stdenv.lib; {

done
