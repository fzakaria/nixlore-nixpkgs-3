From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.nilearn: 0.2.5 -> 0.3.1
Date: Wed, 13 Sep 2017 07:18:21 +0000
Message-ID: <29178.rc138540595@nixpkgs.nixlore.dev>
In-Reply-To: <29178.patch.cdfd830e5e34@nixpkgs.nixlore.dev>
References: <29178@nixpkgs.nixlore.dev> <29178.patch.cdfd830e5e34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29178#discussion_r138540595
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -13288,15 +13288,15 @@ in {
> [...]
>  
>    nilearn = buildPythonPackage rec {
> -    version = "0.2.5";
> +    version = "0.3.1";
>      name = "nilearn-${version}";
>  
>      # package seems to attempt Python 3 compatibility, but throws UnicodeDecodeError when building:
>      disabled = isPy3k;

Is this still the case with 0.3.1 ?
