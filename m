From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] behave: 1.2.5 -> 1.2.6
Date: Mon, 05 Mar 2018 23:23:58 +0000
Message-ID: <36359.rc172363705@nixpkgs.nixlore.dev>
In-Reply-To: <36359.patch.e39f948cb0c9@nixpkgs.nixlore.dev>
References: <36359@nixpkgs.nixlore.dev> <36359.patch.e39f948cb0c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36359#discussion_r172363705
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parse/default.nix b/pkgs/development/python-modules/parse/default.nix
> @@ -3,22 +3,14 @@
>  }:
>  buildPythonPackage rec {
>    pname = "parse";
> -  version = "1.6.6";
> +  version = "1.8.2";

Can you make this a separate commit?
