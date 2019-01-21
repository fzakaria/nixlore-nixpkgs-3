From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Mon, 21 Jan 2019 15:29:23 +0000
Message-ID: <54425.rc249491776@nixpkgs.nixlore.dev>
In-Reply-To: <54425.r194645680@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.r194645680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r249491776
X-GitHub-Login: dotlambda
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

I'm not sure about capitalizing this one.
