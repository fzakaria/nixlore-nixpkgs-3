From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] added pythonPackages.tensorboardX
Date: Fri, 04 Jan 2019 22:10:18 +0000
Message-ID: <52939.rc245434571@nixpkgs.nixlore.dev>
In-Reply-To: <52939.patch.9c86c74cd6d9@nixpkgs.nixlore.dev>
References: <52939@nixpkgs.nixlore.dev> <52939.patch.9c86c74cd6d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52939#discussion_r245434571
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4933,6 +4933,8 @@ in {
>  
>    suseapi = callPackage ../development/python-modules/suseapi { };
>  
> +  tensorboardX = callPackage ../development/python-modules/tensorboardX { };

attribute name and filename needs to be the normalized name, so all lowercase
