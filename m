From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Mon, 21 Jan 2019 17:55:36 +0000
Message-ID: <54425.rc249539313@nixpkgs.nixlore.dev>
In-Reply-To: <54425.rc249491776@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.rc249491776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r249539313
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sr-ht/meta.nix b/pkgs/applications/version-management/sr-ht/meta.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ];
> +
> +  PKGVER = version;
> +  SRHT_PATH = "${srht}/${python3Packages.python.sitePackages}/srht";
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://git.sr.ht/~sircmpwn/meta.sr.ht";
> +    description = "meta.sr.ht website";

I think if the description would actually describe something the problem wouldn't exist ;-)
