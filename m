From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx-config-formatter: Init at 2016-06-16
Date: Fri, 27 Jan 2017 16:52:02 +0000
Message-ID: <22179.rc98243226@nixpkgs.nixlore.dev>
In-Reply-To: <22179.rc98231771@nixpkgs.nixlore.dev>
References: <22179@nixpkgs.nixlore.dev> <22179.rc98231771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22179#discussion_r98243226
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nginx-config-formatter/default.nix b/pkgs/tools/misc/nginx-config-formatter/default.nix
> @@ -0,0 +1,32 @@
> +{ stdenv, fetchFromGitHub, python3 }:
> +
> +stdenv.mkDerivation rec {
> +  version = "2016-06-16";
> +  name = "nginx-config-formatter-${version}";

@rycee you're right
https://nixos.org/nix/manual/#versions
I thought Nix didn't version comparisons but it does.
