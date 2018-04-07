From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set: major updates
Date: Sat, 07 Apr 2018 06:01:11 +0000
Message-ID: <38483.rc179909536@nixpkgs.nixlore.dev>
In-Reply-To: <38483.rc179871796@nixpkgs.nixlore.dev>
References: <38483@nixpkgs.nixlore.dev> <38483.rc179871796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38483#discussion_r179909536
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ftfy/default.nix b/pkgs/development/python-modules/ftfy/default.nix
> @@ -11,7 +11,7 @@
>  buildPythonPackage rec {
>    pname = "ftfy";
>  
> -  version = "4.4.3";
> +  version = "5.3.0";
>    # ftfy v5 only supports python3. Since at the moment the only
>    # packages that use ftfy are spacy and textacy which both support
>    # python 2 and 3, they have pinned ftfy to the v4 branch.

Done. I've force-pushed to the branch.
