From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison-ucm: init at 1.0.M1c alpha
Date: Wed, 07 Aug 2019 19:23:42 +0000
Message-ID: <66249.rc311723102@nixpkgs.nixlore.dev>
In-Reply-To: <66249.patch.4673896662e1@nixpkgs.nixlore.dev>
References: <66249@nixpkgs.nixlore.dev> <66249.patch.4673896662e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66249#discussion_r311723102
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/unison/default.nix b/pkgs/development/compilers/unison/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +      {
> +        email = "dave.nicponski@gmail.com";
> +        github = "virusdave";
> +        name = "Dave Nicponski";
> +      }
> +    ];
> +
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
    platforms = [ "x86_64-darwin" "x86_64-linux" ];
```

binary package that only supports these platforms
