From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pushover: init at 0.3
Date: Sun, 18 Mar 2018 09:04:53 +0000
Message-ID: <37293.rc175281931@nixpkgs.nixlore.dev>
In-Reply-To: <37293.patch.3336a7b8acb5@nixpkgs.nixlore.dev>
References: <37293@nixpkgs.nixlore.dev> <37293.patch.3336a7b8acb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37293#discussion_r175281931
X-GitHub-Login: dotlambda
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

@Mic92 That's not true: https://github.com/laprice/pushover/blob/master/test.py
