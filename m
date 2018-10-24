From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.owslib: init at 0.17.0
Date: Wed, 24 Oct 2018 08:29:50 +0000
Message-ID: <48914.rc227688805@nixpkgs.nixlore.dev>
In-Reply-To: <48914.rc227687596@nixpkgs.nixlore.dev>
References: <48914@nixpkgs.nixlore.dev> <48914.rc227687596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48914#discussion_r227688805
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4435,6 +4435,8 @@ in {
>      };
>    };
>  
> +  OWSLib = callPackage ../development/python-modules/OWSLib { };

done.
