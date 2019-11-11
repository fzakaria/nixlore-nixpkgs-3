From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.geopy: 1.20 -> unstable-2019-11-10
Date: Mon, 11 Nov 2019 18:01:53 +0000
Message-ID: <73158.rc344836972@nixpkgs.nixlore.dev>
In-Reply-To: <73158.patch.6d12f065e912@nixpkgs.nixlore.dev>
References: <73158@nixpkgs.nixlore.dev> <73158.patch.6d12f065e912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73158#discussion_r344836972
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geopy/default.nix b/pkgs/development/python-modules/geopy/default.nix
> @@ -1,31 +1,33 @@
> [...]
>  }:
>  
>  buildPythonPackage rec {
> -  pname = "geopy";
> -  version = "1.20.0";
> -  disabled = !isPy27;
> +    pname = "geopy";
> +    version = "2.0-unstable-2019-11-10";

```suggestion
    version = "2019-11-10";
```
