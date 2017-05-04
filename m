From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.PyLD: init at 0.7.2
Date: Thu, 04 May 2017 18:31:04 +0000
Message-ID: <25486.rc114855079@nixpkgs.nixlore.dev>
In-Reply-To: <25486.patch.10abea9eccea@nixpkgs.nixlore.dev>
References: <25486@nixpkgs.nixlore.dev> <25486.patch.10abea9eccea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25486#discussion_r114855079
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -31751,6 +31751,8 @@ EOF
>  
>    distro = callPackage ../development/python-modules/distro { };
>  
> +  PyLD = callPackage ../development/python-modules/PyLD { };

the packages somewhat follow alphabetic order but as you've noticed its a bit messy. Try to find a bit better place than just at the end.
