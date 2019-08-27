From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.elpy: 1.28.0 -> 1.29.1 add tests
Date: Tue, 27 Aug 2019 19:29:23 +0000
Message-ID: <67518.rc318257215@nixpkgs.nixlore.dev>
In-Reply-To: <67518.rc317957530@nixpkgs.nixlore.dev>
References: <67518@nixpkgs.nixlore.dev> <67518.rc317957530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67518#discussion_r318257215
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/elpy/default.nix b/pkgs/development/python-modules/elpy/default.nix
> @@ -1,32 +1,43 @@
> [...]
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "0lx6bf6ajx6wmnns03gva5sh1mmmxahjaqrn735cgwn6j4ikyqfs";
> +  src = fetchFromGitHub {
> +    owner = "jorgenschaefer";
> +    repo = "elpy";
> +    rev = "1.29.1";

great catch! fixed.
