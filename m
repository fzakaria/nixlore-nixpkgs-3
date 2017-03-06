From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mypy
Date: Mon, 06 Mar 2017 22:08:34 +0000
Message-ID: <23565.rc104536674@nixpkgs.nixlore.dev>
In-Reply-To: <23565.rc104518295@nixpkgs.nixlore.dev>
References: <23565@nixpkgs.nixlore.dev> <23565.rc104518295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23565#discussion_r104536674
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -32038,6 +32038,26 @@ EOF
>      };
>    };
>  
> +  typed-ast = buildPythonPackage rec {

yes
