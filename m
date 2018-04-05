From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Update my packages
Date: Thu, 05 Apr 2018 11:38:48 +0000
Message-ID: <38456.rc179433000@nixpkgs.nixlore.dev>
In-Reply-To: <38456.patch.cd042ab504fb@nixpkgs.nixlore.dev>
References: <38456@nixpkgs.nixlore.dev> <38456.patch.cd042ab504fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38456#discussion_r179433000
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/fava/default.nix b/pkgs/applications/office/fava/default.nix
> @@ -5,19 +5,19 @@ let
>  in
>  buildPythonApplication rec {
>    pname = "fava";
> -  version = "1.6";
> +  version = "1.7";
>    name = "${pname}-${version}";

This line isn't needed.
