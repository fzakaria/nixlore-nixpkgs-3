From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/unit: update service configuration and update unit to 1.17
Date: Fri, 24 Apr 2020 05:41:01 +0000
Message-ID: <85225.rc414307932@nixpkgs.nixlore.dev>
In-Reply-To: <85225.rc414297546@nixpkgs.nixlore.dev>
References: <85225@nixpkgs.nixlore.dev> <85225.rc414297546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85225#discussion_r414307932
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/php/default.nix b/nixos/tests/php/default.nix
> @@ -5,4 +5,5 @@
>    fpm = import ./fpm.nix { inherit system pkgs; };
>    httpd = import ./httpd.nix { inherit system pkgs; };
>    pcre = import ./pcre.nix { inherit system pkgs; };
> +  unit = import ./unit.nix { inherit system pkgs; };

I use only php, for other languages ​​I don’t know how to write tests.
