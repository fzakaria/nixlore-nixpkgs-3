From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] nixos-module: taiga (TaigaIO project management platform)
Date: Sun, 14 May 2017 08:09:12 +0000
Message-ID: <25744.rc116374864@nixpkgs.nixlore.dev>
In-Reply-To: <25744.patch.4a971f0c15ab@nixpkgs.nixlore.dev>
References: <25744@nixpkgs.nixlore.dev> <25744.patch.4a971f0c15ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25744#discussion_r116374864
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-ipware/default.nix b/pkgs/development/python-modules/django-ipware/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "00zah4g2h93nbsijz556j97v9qkn9sxcia1a2wrwdwnav2fhzack";
> +  };
> +
> +  doCheck = false;
> +
> +  buildInputs = [ django ];

no need for this one
