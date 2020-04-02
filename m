From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.osqp: remove mkl dependency
Date: Thu, 02 Apr 2020 18:00:45 +0000
Message-ID: <84124.rc402508396@nixpkgs.nixlore.dev>
In-Reply-To: <84124.patch.beedfa5f2726@nixpkgs.nixlore.dev>
References: <84124@nixpkgs.nixlore.dev> <84124.patch.beedfa5f2726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84124#discussion_r402508396
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/osqp/default.nix b/pkgs/development/python-modules/osqp/default.nix
> @@ -23,16 +22,15 @@ buildPythonPackage rec {
>    dontUseCmakeConfigure = true;
>  
>    propagatedBuildInputs = [
> -    numpy
>      future
> +    numpy

Why add these new dependencies? Are they required for the package?
