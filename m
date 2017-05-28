From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pywinrm: 0.1.1 -> 0.2.2
Date: Sun, 28 May 2017 06:37:53 +0000
Message-ID: <26161.rc118834054@nixpkgs.nixlore.dev>
In-Reply-To: <26161.patch.c5b1a9da4bdf@nixpkgs.nixlore.dev>
References: <26161@nixpkgs.nixlore.dev> <26161.patch.c5b1a9da4bdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26161#discussion_r118834054
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -21091,22 +21117,25 @@ in {
> [...]
>      src = pkgs.fetchurl {
>        url = "https://github.com/diyan/pywinrm/archive/v${version}.tar.gz";
> -      sha256 = "1pc0987f6q5sxcgm50a1k1xz2pk45ny9xxnyapaf60662rcavvfb";
> +      sha256 = "1v6c4aaklkcbhm7ky1cwl13lp7y4zzxni5890pi672y6027vz7n9";
>      };
>  
> -    propagatedBuildInputs = with self; [ isodate kerberos xmltodict ];
> +    buildInputs = with self; [ mock pytest ];

checkInputs
