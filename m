From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pip tools
Date: Mon, 13 Mar 2017 20:29:19 +0000
Message-ID: <23801.rc105763271@nixpkgs.nixlore.dev>
In-Reply-To: <23801.rc105666493@nixpkgs.nixlore.dev>
References: <23801@nixpkgs.nixlore.dev> <23801.rc105666493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23801#discussion_r105763271
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -29044,6 +29044,8 @@ EOF
>      };
>    };
>  
> +  first = callPackage ../development/python-modules/first.nix {};

is this necessary?
