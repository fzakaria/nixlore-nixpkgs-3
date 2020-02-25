From: "ngerstle" <ngerstle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keycloak: init 9.0.0
Date: Tue, 25 Feb 2020 07:03:19 +0000
Message-ID: <80897.rc383690984@nixpkgs.nixlore.dev>
In-Reply-To: <80897.rc383407092@nixpkgs.nixlore.dev>
References: <80897@nixpkgs.nixlore.dev> <80897.rc383407092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80897#discussion_r383690984
X-GitHub-Login: ngerstle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26040,4 +26040,6 @@ in
>    quartus-prime-lite = callPackage ../applications/editors/quartus-prime {};
>  
>    go-license-detector = callPackage ../development/tools/misc/go-license-detector { };
> +
> +  keycloak = callPackage ../servers/keycloak {};

I hope putting it between `knot-dns` and `jetty` is ok? the `### SERVERS` section looked close to, but not entirely, alphabetically sorted.
