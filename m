From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Nikola CMS: init at 7.8.3
Date: Mon, 30 Jan 2017 17:06:11 +0000
Message-ID: <22147.rc98488921@nixpkgs.nixlore.dev>
In-Reply-To: <22147.patch.5b752476ef98@nixpkgs.nixlore.dev>
References: <22147@nixpkgs.nixlore.dev> <22147.patch.5b752476ef98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22147#discussion_r98488921
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -14595,6 +14651,36 @@ in {
> [...]
> +    name = "${pname}-${version}";
> +
> +    version = "7.8.3";
> +
> +    src = pkgs.fetchurl {
> +      url = "mirror://pypi/N/${pname}/${name}.tar.gz";
> +      sha256 = "12kcnvwy9dr194riji6iird1zpdcv252d19lfvabr39rsi9658jl";
> +    };

are tests working?
