From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.scs: init at 2.1.1
Date: Mon, 03 Feb 2020 22:16:38 +0000
Message-ID: <78897.rc374372817@nixpkgs.nixlore.dev>
In-Reply-To: <78897.rc374324727@nixpkgs.nixlore.dev>
References: <78897@nixpkgs.nixlore.dev> <78897.rc374324727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78897#discussion_r374372817
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4980,6 +4980,8 @@ in {
>    python-simple-hipchat = callPackage ../development/python-modules/python-simple-hipchat {};
>    python_simple_hipchat = self.python-simple-hipchat;
>  
> +  scs = callPackage ../development/python-modules/scs { };

True, thanks.
