From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zxing-cpp: init at latest commit from march-20-2019
Date: Mon, 18 May 2020 12:54:11 +0000
Message-ID: <88065.rc426603705@nixpkgs.nixlore.dev>
In-Reply-To: <88065.patch.23285b04ab7f@nixpkgs.nixlore.dev>
References: <88065@nixpkgs.nixlore.dev> <88065.patch.23285b04ab7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88065#discussion_r426603705
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/zxing-cpp/default.nix b/pkgs/tools/graphics/zxing-cpp/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +, fetchpatch
> +, cmake
> +, opencv
> +}:
> +stdenv.mkDerivation rec {
> +
> +  pname = "zxing-cpp";
> +  version = "0.0";

Naming/Versioning of stuff without a version is currently discussed here:
https://github.com/NixOS/nixpkgs/pull/88023
