From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensans-ttf: change source to salsa, rename to open-sans
Date: Wed, 05 Dec 2018 21:13:35 +0000
Message-ID: <51529.rc239239393@nixpkgs.nixlore.dev>
In-Reply-To: <51529.rc238866879@nixpkgs.nixlore.dev>
References: <51529@nixpkgs.nixlore.dev> <51529.rc238866879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51529#discussion_r239239393
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/open-sans/default.nix b/pkgs/data/fonts/open-sans/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pname = "open-sans";
> +  version = "1.11";
> +
> +  src = fetchFromGitLab {
> +    domain = "salsa.debian.org";
> +    owner = "fonts-team";
> +    repo = "fonts-open-sans";
> +    rev = "fa55fea78526fb0356be9cdd8f92f53c92f807b9";

Right this isn't a hierarchical structure.
