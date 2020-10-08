From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prevo: init at 0.2
Date: Thu, 08 Oct 2020 07:29:21 +0000
Message-ID: <85040.rc501504309@nixpkgs.nixlore.dev>
In-Reply-To: <85040.rc500730757@nixpkgs.nixlore.dev>
References: <85040@nixpkgs.nixlore.dev> <85040.rc500730757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85040#discussion_r501504309
X-GitHub-Login: das-g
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

Thank you for making the `gpl2` &rarr; `gpl2Only` changes with https://github.com/NixOS/nixpkgs/compare/13566aa9b548aca1562b8fce7c7a112fb2c2e45b..905cf1555c59411672c7581109d0d7921e80c47e

I was still trying to find out whether my assessment of https://github.com/bpeel/revo 's licence was still correct.
