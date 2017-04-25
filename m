From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rtv: 1.14.1 -> 1.15.1
Date: Tue, 25 Apr 2017 21:06:37 +0000
Message-ID: <25207.rc113311875@nixpkgs.nixlore.dev>
In-Reply-To: <25207.patch.e66c9221d6eb@nixpkgs.nixlore.dev>
References: <25207@nixpkgs.nixlore.dev> <25207.patch.e66c9221d6eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25207#discussion_r113311875
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10227,6 +10227,32 @@ in {
>      };
>    };
>  
> +
> +  vcrpy = buildPythonPackage rec {

Please add new packages to `python-modules` and only reference them here.
