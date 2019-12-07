From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.irmin: init at 1.4.0
Date: Sat, 07 Dec 2019 07:34:28 +0000
Message-ID: <74818.rc355106450@nixpkgs.nixlore.dev>
In-Reply-To: <74818.patch.9017bd85eef6@nixpkgs.nixlore.dev>
References: <74818@nixpkgs.nixlore.dev> <74818.patch.9017bd85eef6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74818#discussion_r355106450
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -314,6 +314,8 @@ let
>        then callPackage ../development/ocaml-modules/ipaddr { }
>        else ipaddr_p4;
>  
> +    irmin = callPackage ../development/ocaml-modules/irmin { };

```suggestion
    irmin_1 = callPackage ../development/ocaml-modules/irmin/1.4.nix { };
```

Can you please leave room for irmin 2? Thanks.
