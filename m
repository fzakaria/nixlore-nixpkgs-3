From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] music-assistant: 2.10.6 -> 2.11.1
Date: Wed, 23 Dec 2026 16:52:36 +0000
Message-ID: <606534.rc5035737793@nixpkgs.nixlore.dev>
In-Reply-To: <606534.patch.a5f2b09ff29b@nixpkgs.nixlore.dev>
References: <606534@nixpkgs.nixlore.dev> <606534.patch.a5f2b09ff29b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606534#discussion_r5035737793
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/toothspin/package.nix b/pkgs/by-name/to/toothspin/package.nix
> @@ -6,20 +6,18 @@
>  
>  python3Packages.buildPythonApplication rec {
>    pname = "toothspin";
> -  version = "0.7.1";
> +  version = "0.8.0";

related fallout from updating aiosendspin (tried not to break related packages)
