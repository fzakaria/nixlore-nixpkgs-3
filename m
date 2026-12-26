From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dasbus: fix version
Date: Sat, 26 Dec 2026 17:45:59 +0000
Message-ID: <604879.rc5061956590@nixpkgs.nixlore.dev>
In-Reply-To: <604879.patch.a67914985152@nixpkgs.nixlore.dev>
References: <604879@nixpkgs.nixlore.dev> <604879.patch.a67914985152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604879#discussion_r5061956590
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226174559.5ipAKHYNGTRFVgzAsfX13catrtQ3u35jP-8BhHwg35g@z>

> diff --git a/pkgs/development/python-modules/dasbus/default.nix b/pkgs/development/python-modules/dasbus/default.nix
> @@ -10,7 +10,7 @@
>  
>  buildPythonPackage {
>    pname = "dasbus";
> -  version = "unstable-11-10-2022";
> +  version = "1.7-2022-unstable-11-10";

```suggestion
  version = "1.7-unstable-2022-11-10";
```
