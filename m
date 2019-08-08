From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ctrtool update
Date: Thu, 08 Aug 2019 15:20:47 +0000
Message-ID: <66079.rc312095976@nixpkgs.nixlore.dev>
In-Reply-To: <66079.rc311126560@nixpkgs.nixlore.dev>
References: <66079@nixpkgs.nixlore.dev> <66079.rc311126560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66079#discussion_r312095976
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/ctrtool/default.nix b/pkgs/tools/archivers/ctrtool/default.nix
> @@ -2,13 +2,13 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "ctrtool";
> -  version = "0.15";
> +  version = "0.16";
>  
>    src = fetchFromGitHub {
> -    owner  = "profi200";
> +    owner  = "jakcron";

github redirect the url : https://github.com/profi200/Project_CTR/ -> https://github.com/jakcron/Project_CTR
