From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unison: fix build with ocamlPackages_4_09
Date: Mon, 16 Mar 2020 11:26:26 +0000
Message-ID: <82619.rc392949402@nixpkgs.nixlore.dev>
In-Reply-To: <82619.patch.8b1eeba0fc86@nixpkgs.nixlore.dev>
References: <82619@nixpkgs.nixlore.dev> <82619.patch.8b1eeba0fc86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82619#discussion_r392949402
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22044,7 +22044,7 @@ in
>  
>    unison = callPackage ../applications/networking/sync/unison {
>      enableX11 = config.unison.enableX11 or true;
> -    ocamlPackages = ocaml-ng.ocamlPackages_4_05;
> +    ocamlPackages = ocaml-ng.ocamlPackages_4_09;

```suggestion
```
