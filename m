From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imread: 0.5.1 -> 0.6
Date: Mon, 03 Oct 2016 10:16:32 +0000
Message-ID: <19189.rc81523569@nixpkgs.nixlore.dev>
In-Reply-To: <19189.patch.43f13dacb901@nixpkgs.nixlore.dev>
References: <19189@nixpkgs.nixlore.dev> <19189.patch.43f13dacb901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19189#discussion_r81523569
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7258,7 +7258,7 @@ in modules // {
>  
>      meta = with stdenv.lib; {
>        description = "Python package to load images as numpy arrays";
> -      homepage = https://readthedocs.org/projects/imread/;
> +      homepage = http://imread.readthedocs.io/en/latest/;

no https anymore? :stuck_out_tongue:
