From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] litmus: init at 0.13
Date: Thu, 05 Sep 2019 10:18:56 +0000
Message-ID: <68118.rc321181511@nixpkgs.nixlore.dev>
In-Reply-To: <68118.rc320933025@nixpkgs.nixlore.dev>
References: <68118@nixpkgs.nixlore.dev> <68118.rc320933025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68118#discussion_r321181511
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/litmus/default.nix b/pkgs/tools/networking/litmus/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchurl, openssl }:
> +
> +stdenv.mkDerivation rec {
> +  version = "0.13";
> +  name = "litmus-${version}";

No, I won't and I can't document it.
It's the duty of the ones who want to promote ``pname`` to document it, including why and how exactly to use it.
