From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] litmus: init at 0.13
Date: Wed, 04 Sep 2019 19:31:22 +0000
Message-ID: <68118.rc320935935@nixpkgs.nixlore.dev>
In-Reply-To: <68118.rc320933025@nixpkgs.nixlore.dev>
References: <68118@nixpkgs.nixlore.dev> <68118.rc320933025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68118#discussion_r320935935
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

Is there any documentation about name vs. pname? I cannot find anything in the documentation.
