From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] framac: 18 -> 19 and update why3
Date: Tue, 23 Jul 2019 20:10:23 +0000
Message-ID: <63494.rc306510227@nixpkgs.nixlore.dev>
In-Reply-To: <63494.patch.d82a0f228616@nixpkgs.nixlore.dev>
References: <63494@nixpkgs.nixlore.dev> <63494.patch.d82a0f228616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63494#discussion_r306510227
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9144,7 +9144,9 @@ in
>    foreman = callPackage ../tools/system/foreman { };
>    goreman = callPackage ../tools/system/goreman { };
>  
> -  framac = callPackage ../development/tools/analysis/frama-c { };
> +  framac = callPackage ../development/tools/analysis/frama-c { 
> +    ocamlPackages = ocaml-ng.ocamlPackages_4_05;

Is something wrong with 4.06?
