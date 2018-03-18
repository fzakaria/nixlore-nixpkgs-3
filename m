From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pushover: init at 0.3
Date: Sun, 18 Mar 2018 10:06:03 +0000
Message-ID: <37293.rc175283476@nixpkgs.nixlore.dev>
In-Reply-To: <37293.rc175281931@nixpkgs.nixlore.dev>
References: <37293@nixpkgs.nixlore.dev> <37293.rc175281931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37293#discussion_r175283476
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pushover/default.nix b/pkgs/development/python-modules/pushover/default.nix
> @@ -12,7 +12,7 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs = [ requests ];
>  
> -  # checks crash
> +  # there are no tests

fixed: c3535901c3b64e244604be89b144a0e3330525f9
