From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pySMART_smartx: init at 0.3.10
Date: Tue, 15 Oct 2019 18:10:31 +0000
Message-ID: <70927.rc335101557@nixpkgs.nixlore.dev>
In-Reply-To: <70927.patch.9546fa2aa83e@nixpkgs.nixlore.dev>
References: <70927@nixpkgs.nixlore.dev> <70927.patch.9546fa2aa83e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70927#discussion_r335101557
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1040,6 +1040,8 @@ in {
>      inherit (pkgs) cmake qt5 ninja;
>    });
>  
> +  pySMART_smartx = callPackage ../development/python-modules/pySMART_smartx { };

the attribute name needs to be a normalized name, so `pysmart-smartx`.
