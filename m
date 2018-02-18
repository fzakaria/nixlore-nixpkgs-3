From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dkimpy: 0.6.2 -> 0.7.1
Date: Sun, 18 Feb 2018 15:56:59 +0000
Message-ID: <34980.rc168956198@nixpkgs.nixlore.dev>
In-Reply-To: <34980.patch.622a3df21d3e@nixpkgs.nixlore.dev>
References: <34980@nixpkgs.nixlore.dev> <34980.patch.622a3df21d3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34980#discussion_r168956198
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dkimpy/default.nix b/pkgs/development/python-modules/dkimpy/default.nix
> @@ -1,20 +1,19 @@
> [...]
>  
>  buildPythonApplication rec {
> -  name = "${pname}-${version}";
>    pname = "dkimpy";
> -  majorversion = "0.6";
> -  minorversion = "2";
> +  majorversion = "0.7";
> +  minorversion = "0";

same here
