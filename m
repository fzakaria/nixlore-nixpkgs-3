From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix Numpy on PyPy
Date: Thu, 10 Jan 2019 19:31:37 +0000
Message-ID: <53771.rc246892570@nixpkgs.nixlore.dev>
In-Reply-To: <53771.rc246892495@nixpkgs.nixlore.dev>
References: <53771@nixpkgs.nixlore.dev> <53771.rc246892495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53771#discussion_r246892570
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/funcsigs/default.nix b/pkgs/development/python-modules/funcsigs/default.nix
> @@ -9,6 +9,10 @@ buildPythonPackage rec {
>      inherit pname version;
>      sha256 = "0l4g5818ffyfmfs1a924811azhjj8ax9xd1cffr1mzd3ycn0zfx7";
>    };
> +  
> +  patches = [
> +    ./funcsigs-1.0.2-fix-pypy3-tests.patch

How do I do that?
