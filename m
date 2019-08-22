From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wsproto: 0.14.1 -> 0.15.0
Date: Thu, 22 Aug 2019 22:25:51 +0000
Message-ID: <67303.rc316909805@nixpkgs.nixlore.dev>
In-Reply-To: <67303.rc316903992@nixpkgs.nixlore.dev>
References: <67303@nixpkgs.nixlore.dev> <67303.rc316903992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67303#discussion_r316909805
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wsproto/default.nix b/pkgs/development/python-modules/wsproto/default.nix
> @@ -1,15 +1,19 @@
> [...]
> +, pytest
> +}:
>  
>  buildPythonPackage rec {
>    pname = "wsproto";
> -  version = "0.14.1";
> +  version = "0.15.0";
> +  disabled = isPy27;

updated, 2.7 && 3.5 -> 0.14.1 and 3.6 && 3.7 -> 0.15.0
