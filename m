From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sage: 8.2 -> 8.3
Date: Tue, 10 Jul 2018 13:50:01 +0000
Message-ID: <43281.rc201349380@nixpkgs.nixlore.dev>
In-Reply-To: <43281.patch.86f058c8427d@nixpkgs.nixlore.dev>
References: <43281@nixpkgs.nixlore.dev> <43281.patch.86f058c8427d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43281#discussion_r201349380
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipython/5.nix b/pkgs/development/python-modules/ipython/5.nix
> @@ -38,6 +39,14 @@ buildPythonPackage rec {
>      substituteInPlace setup.py --replace "'gnureadline'" " "
>    '';
>  
> +  patches = [
> +    (fetchpatch {

Why? Please add a comment.
