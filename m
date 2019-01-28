From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fdroidserver: 2016-05-31 -> 1.1
Date: Mon, 28 Jan 2019 22:10:14 +0000
Message-ID: <54813.rc251615651@nixpkgs.nixlore.dev>
In-Reply-To: <54813.rc251452845@nixpkgs.nixlore.dev>
References: <54813@nixpkgs.nixlore.dev> <54813.rc251452845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54813#discussion_r251615651
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fdroidserver/default.nix b/pkgs/development/python-modules/fdroidserver/default.nix
> @@ -1,30 +1,72 @@
> [...]
> +, qrcode
> +, requests
> +, ruamel_yaml
> +, stdenv }:
>  
>  buildPythonPackage rec {
> -  version = "2016-05-31";
> +  version = "1.1a";

And wouldn't you know it, 1.1 was just released officially :D
