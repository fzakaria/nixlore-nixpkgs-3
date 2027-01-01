From: "Gernomaly" <Gernomaly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ranger: change pname to ranger-fm to fix build
Date: Fri, 01 Jan 2027 23:21:01 +0000
Message-ID: <607165.rc5119457792@nixpkgs.nixlore.dev>
In-Reply-To: <607165.rc5067824720@nixpkgs.nixlore.dev>
References: <607165@nixpkgs.nixlore.dev> <607165.rc5067824720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607165#discussion_r5119457792
X-GitHub-Login: Gernomaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ranger/package.nix b/pkgs/by-name/ra/ranger/package.nix
> @@ -18,7 +18,7 @@
>  }:
>  
>  python3Packages.buildPythonApplication {
> -  pname = "ranger";
> +  pname = "ranger-fm";

thank you for reverting it! (for next time id suggest also having a look at how its usually named on eg the website of the project etc., instead of "just" the setup.py) /not mean
