From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openjdk: 12.0.2 -> 13.0.2
Date: Tue, 10 Mar 2020 17:14:37 +0000
Message-ID: <70983.rc390477418@nixpkgs.nixlore.dev>
In-Reply-To: <70983.patch.36ae82fd3a7a@nixpkgs.nixlore.dev>
References: <70983@nixpkgs.nixlore.dev> <70983.patch.36ae82fd3a7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70983#discussion_r390477418
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/default.nix b/pkgs/development/compilers/openjdk/default.nix
> @@ -1,32 +1,32 @@
> [...]
>  }:
>  
>  let
> -  major = "12";
> +  major = "13";
>    update = ".0.2";
> -  build = "ga";
> +  build = "-ga";

```suggestion
  build = "ga";
```
