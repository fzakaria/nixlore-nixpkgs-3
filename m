From: "mmai" <mmai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Tue, 24 Sep 2019 18:24:33 +0000
Message-ID: <53416.rc327767268@nixpkgs.nixlore.dev>
In-Reply-To: <53416.rc322141844@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev> <53416.rc322141844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#discussion_r327767268
X-GitHub-Login: mmai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unicode-slugify/default.nix b/pkgs/development/python-modules/unicode-slugify/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "34cf3afefa6480efe705a4fc0eaeeaf7f49754aec322ba3e8b2f27dc1cbcf650";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "Unicode Slugify is a slugifier that generates unicode slugs. It was originally used in the Firefox Add-ons web site to generate slugs for add-ons and add-on collections. Many of these add-ons and collections had unicode characters and required more than simple transliteration.";

fixed
