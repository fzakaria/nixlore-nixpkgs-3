From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ctrtool update
Date: Tue, 06 Aug 2019 15:24:41 +0000
Message-ID: <66079.rc311126560@nixpkgs.nixlore.dev>
In-Reply-To: <66079.patch.4b594c3d8f73@nixpkgs.nixlore.dev>
References: <66079@nixpkgs.nixlore.dev> <66079.patch.4b594c3d8f73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66079#discussion_r311126560
X-GitHub-Login: aanderse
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

Please explain why this change can be trusted, preferably citing an official source.
