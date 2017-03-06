From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mypy
Date: Mon, 06 Mar 2017 20:47:33 +0000
Message-ID: <23565.rc104518295@nixpkgs.nixlore.dev>
In-Reply-To: <23565.patch.18f1127f0582@nixpkgs.nixlore.dev>
References: <23565@nixpkgs.nixlore.dev> <23565.patch.18f1127f0582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23565#discussion_r104518295
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -32038,6 +32038,26 @@ EOF
>      };
>    };
>  
> +  typed-ast = buildPythonPackage rec {

can you put this in `pkgs/development/python-modules/typed-ast/default.nix
