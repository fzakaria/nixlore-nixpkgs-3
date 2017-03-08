From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.lit: init at 0.5
Date: Wed, 08 Mar 2017 16:28:28 +0000
Message-ID: <23643.rc104958012@nixpkgs.nixlore.dev>
In-Reply-To: <23643.r25815541@nixpkgs.nixlore.dev>
References: <23643@nixpkgs.nixlore.dev> <23643.r25815541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23643#discussion_r104958012
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8242,6 +8242,25 @@ in {
>      };
>    };
>  
> +  lit = buildPythonApplication rec {

applications do not belong here
