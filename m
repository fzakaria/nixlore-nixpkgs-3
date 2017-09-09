From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Moe: init at 1.9
Date: Sat, 09 Sep 2017 12:58:14 +0000
Message-ID: <29114.rc137925997@nixpkgs.nixlore.dev>
In-Reply-To: <29114.rc137911193@nixpkgs.nixlore.dev>
References: <29114@nixpkgs.nixlore.dev> <29114.rc137911193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29114#discussion_r137925997
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/moe/default.nix b/pkgs/applications/editors/moe/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  version = "1.9";
> +
> +  src = fetchurl {
> +    url = "mirror://gnu/moe/${name}.tar.lz";
> +    sha256 = "1wsfzy0iia0c89wnx1ilzw54wqcmlp2nz8mkpvc393z0zagrx48q";
> +  };
> +
> +  nativeBuildInputs = [ lzip ]

Oh man, I was very distracted yesterday.
