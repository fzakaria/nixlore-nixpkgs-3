From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Shared monitoring plugins
Date: Tue, 08 Aug 2017 07:53:35 +0000
Message-ID: <28025.rc131843589@nixpkgs.nixlore.dev>
In-Reply-To: <28025.rc131835075@nixpkgs.nixlore.dev>
References: <28025@nixpkgs.nixlore.dev> <28025.rc131835075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28025#discussion_r131843589
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -29464,6 +29464,25 @@ EOF
>      };
>    };
>  
> +  pywbem = buildPythonPackage rec {

I did not know that had been split up, thanks!
