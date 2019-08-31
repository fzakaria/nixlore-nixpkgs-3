From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roxterm: 3.3.2 -> 3.7.5
Date: Sat, 31 Aug 2019 20:13:56 +0000
Message-ID: <67807.rc319735218@nixpkgs.nixlore.dev>
In-Reply-To: <67807.patch.dfee5f09acaa@nixpkgs.nixlore.dev>
References: <67807@nixpkgs.nixlore.dev> <67807.patch.dfee5f09acaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67807#discussion_r319735218
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/roxterm/default.nix b/pkgs/applications/misc/roxterm/default.nix
> @@ -1,54 +1,38 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "roxterm";
> +  version = "3.7.5";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/roxterm/${name}.tar.xz";
> -    sha256 = "0vjh7k4jm4bd01j88w9bmvq27zqsajjzy131fpi81zkii5lisl1k";
> +    url = "https://github.com/realh/roxterm/archive/${version}.tar.gz";

Do you mind adding a reference for changing the code source? Quickly looking at the website doesn't prove that this repository is related to the upstream.
