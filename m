From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flatpak: 1.0.5 -> 1.1.2
Date: Mon, 24 Dec 2018 19:55:20 +0000
Message-ID: <52754.rc243855643@nixpkgs.nixlore.dev>
In-Reply-To: <52754.patch.a17933be4de6@nixpkgs.nixlore.dev>
References: <52754@nixpkgs.nixlore.dev> <52754.patch.a17933be4de6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52754#discussion_r243855643
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xdg-desktop-portal/default.nix b/pkgs/development/libraries/xdg-desktop-portal/default.nix
> @@ -11,20 +11,22 @@ in stdenv.mkDerivation rec {
> [...]
>      rev = version;
> -    sha256 = "113k5sr4l58rm8sgp4qbjrhyjg37c5ad54i58njsm98knb5r2ppv";
> +    sha256 = "10dv628gci6vcs0rbyp4wb6yvigw2i1jj9x7ii6ckxjir5rff5dx";
>    };
>  
>    patches = [
>      ./respect-path-env-var.patch
> +    ./0001-test-doc-portal-Skip-all-tests-if-FUSE-isn-t-support.patch

Please add a link to the source.
