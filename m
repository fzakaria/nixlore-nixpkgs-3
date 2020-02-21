From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crystal: 0.32.1 -> 0.33.0
Date: Fri, 21 Feb 2020 17:11:44 +0000
Message-ID: <80390.rc382702084@nixpkgs.nixlore.dev>
In-Reply-To: <80390.patch.a0dae99f90d8@nixpkgs.nixlore.dev>
References: <80390@nixpkgs.nixlore.dev> <80390.patch.a0dae99f90d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80390#discussion_r382702084
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -271,7 +278,13 @@ in rec {
>      binary = binaryCrystal_0_31;
>    };
>  
> -  crystal = crystal_0_32;
> +  crystal_0_33 = generic {
> +    version = "0.33.0";
> +    sha256  = "1zg0qixcws81s083wrh54hp83ng2pa8iyyafaha55mzrh8293jbi";

```suggestion
    sha256 = "1zg0qixcws81s083wrh54hp83ng2pa8iyyafaha55mzrh8293jbi";
```
