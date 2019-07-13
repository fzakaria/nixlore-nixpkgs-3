From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waifu2x-converter-cpp: 5.2.4 -> 5.3 + OpenCL support
Date: Sat, 13 Jul 2019 20:42:24 +0000
Message-ID: <64345.rc303218293@nixpkgs.nixlore.dev>
In-Reply-To: <64345.rc303053135@nixpkgs.nixlore.dev>
References: <64345@nixpkgs.nixlore.dev> <64345.rc303053135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64345#discussion_r303218293
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/waifu2x-converter-cpp/default.nix b/pkgs/tools/graphics/waifu2x-converter-cpp/default.nix
> @@ -1,34 +1,64 @@
> [...]
> +
> +, cmake
> +, cudatoolkit
> +, ocl-icd
> +, opencl-headers
> +, opencv3
> +, pkgconfig
> +, waifu2x-converter-cpp

Yeah, that seems a lot simpler!
