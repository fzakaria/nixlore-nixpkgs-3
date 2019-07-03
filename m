From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mautrix-telegram: 0.5.2 -> 0.6.0
Date: Wed, 03 Jul 2019 08:19:17 +0000
Message-ID: <63947.rc299831105@nixpkgs.nixlore.dev>
In-Reply-To: <63947.rc299825173@nixpkgs.nixlore.dev>
References: <63947@nixpkgs.nixlore.dev> <63947.rc299825173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63947#discussion_r299831105
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mautrix-telegram/default.nix b/pkgs/servers/mautrix-telegram/default.nix
> @@ -1,14 +1,16 @@
> [...]
> +{ lib, python3, fetchFromGitHub, mautrix-telegram }:
>  
>  with python3.pkgs;
>  
>  buildPythonPackage rec {
>    pname = "mautrix-telegram";
> -  version = "0.5.2";
> +  version = "0.6.0-rc1";

It's only a draft PR to test the new version, I will update it when stable is out
