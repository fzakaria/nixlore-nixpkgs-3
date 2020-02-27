From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bravado-core: init at 5.16.1
Date: Thu, 27 Feb 2020 21:06:11 +0000
Message-ID: <81186.rc385371086@nixpkgs.nixlore.dev>
In-Reply-To: <81186.patch.cdd572d29d04@nixpkgs.nixlore.dev>
References: <81186@nixpkgs.nixlore.dev> <81186.patch.cdd572d29d04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81186#discussion_r385371086
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bravado-core/default.nix b/pkgs/development/python-modules/bravado-core/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    webcolors
> +    jsonpointer
> +    idna
> +  ];
> +
> +  meta = with lib; {
> +    description = "Library for adding Swagger support to clients and servers";
> +    homepage = https://github.com/Yelp/bravado-core;

```suggestion
    homepage = "https://github.com/Yelp/bravado-core";
```
