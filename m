From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libosinfo: 1.1.0 -> 1.2.0, osinfo-db: 20180903 -> 20180920
Date: Sun, 30 Sep 2018 05:24:44 +0000
Message-ID: <47509.rc221447855@nixpkgs.nixlore.dev>
In-Reply-To: <47509.rc221439270@nixpkgs.nixlore.dev>
References: <47509@nixpkgs.nixlore.dev> <47509.rc221439270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47509#discussion_r221447855
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libosinfo/default.nix b/pkgs/development/libraries/libosinfo/default.nix
> @@ -20,6 +20,8 @@ stdenv.mkDerivation rec {
>  
>    patches = [
>      ./osinfo-db-data-dir.patch
> +    ./0001-tests-Expand-the-arch-s-parser-for-isodetect.patch
> +    ./0002-db-Force-anchored-patterns-when-matching-regex.patch

Sure thing! Updated accordingly. o7
