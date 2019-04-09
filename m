From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waifu2x-converter-cpp: init at 5.2.1
Date: Tue, 09 Apr 2019 16:58:13 +0000
Message-ID: <50398.rc273593686@nixpkgs.nixlore.dev>
In-Reply-To: <50398.patch.e26b138632fb@nixpkgs.nixlore.dev>
References: <50398@nixpkgs.nixlore.dev> <50398.patch.e26b138632fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50398#discussion_r273593686
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/waifu2x-converter-cpp/default.nix b/pkgs/tools/graphics/waifu2x-converter-cpp/default.nix
> @@ -0,0 +1,32 @@
> +{ stdenv, fetchFromGitHub, cmake, pkgconfig, opencv3, opencl-headers,
> +  cudaSupport ? false , cudatoolkit ? null }:
> +stdenv.mkDerivation rec {
> +  name = "${pname}-${version}";
> +  pname = "waifu2x-converter-cpp";
> +  version = "5.2.1";

Please bump to most recent release (currently 5.2.4).
