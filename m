From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: add missing descriptions & homepages
Date: Sat, 09 Nov 2019 08:03:38 +0000
Message-ID: <73072.rc344433880@nixpkgs.nixlore.dev>
In-Reply-To: <73072.patch.92d66a9d9519@nixpkgs.nixlore.dev>
References: <73072@nixpkgs.nixlore.dev> <73072.patch.92d66a9d9519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73072#discussion_r344433880
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/oh/default.nix b/pkgs/shells/oh/default.nix
> @@ -14,4 +14,10 @@ buildGoPackage rec {
>    };
>  
>    goDeps = ./deps.nix;
> +
> +  meta = {

```suggestion
  meta = with lib;
```

For the licenses.
