From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nox: fix darwin build
Date: Tue, 02 May 2017 05:01:51 +0000
Message-ID: <25414.rc114248810@nixpkgs.nixlore.dev>
In-Reply-To: <25414.patch.74686d6c8ca4@nixpkgs.nixlore.dev>
References: <25414@nixpkgs.nixlore.dev> <25414.patch.74686d6c8ca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25414#discussion_r114248810
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -14114,6 +14115,7 @@ in {
>        description = "Super-fast templating language";
>        homepage = http://www.makotemplates.org;
>        license = licenses.mit;
> +      platforms = platforms.unix;

same here
