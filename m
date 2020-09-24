From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages.nix: Documented some fetch functions
Date: Thu, 24 Sep 2020 17:55:32 +0000
Message-ID: <47680.rc494505587@nixpkgs.nixlore.dev>
In-Reply-To: <47680.patch.ee079cada557@nixpkgs.nixlore.dev>
References: <47680@nixpkgs.nixlore.dev> <47680.patch.ee079cada557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47680#discussion_r494505587
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -152,14 +152,53 @@ with pkgs;
>  
>    etBook = callPackage ../data/fonts/et-book { };
>  
> +  /* `fetchbower name version target outputHash` fetches a package from the
> +     bower package manager (https://bower.io/)
> +
> +     Examples:
> +       fetchbower "jquery" "2.2.2" "1.9.1 - 2" "10sp5h98sqwk90y4k6hbdviwqzvzwqf47r3r51pakch5ii2y7js1"

Why the two version inputs here?
