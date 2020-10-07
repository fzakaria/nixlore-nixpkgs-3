From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prevo: init at 0.2
Date: Wed, 07 Oct 2020 04:29:40 +0000
Message-ID: <85040.rc500730757@nixpkgs.nixlore.dev>
In-Reply-To: <85040.patch.905cf1555c59@nixpkgs.nixlore.dev>
References: <85040@nixpkgs.nixlore.dev> <85040.patch.905cf1555c59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85040#discussion_r500730757
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21163,6 +21163,10 @@ in
>      jre = openjdk11;
>    };
>  
> +  prevo = callPackage ../applications/misc/prevo { };
> +  prevo-data = callPackage ../applications/misc/prevo/data.nix { };
> +  prevo-tools = callPackage ../applications/misc/prevo/tools.nix { };

Why is prevo separate from prevo-tools?
