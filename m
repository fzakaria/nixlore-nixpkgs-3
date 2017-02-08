From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dateutils: init at 0.4.1
Date: Wed, 08 Feb 2017 07:18:10 +0000
Message-ID: <22512.rc100003953@nixpkgs.nixlore.dev>
In-Reply-To: <22512.rc99764903@nixpkgs.nixlore.dev>
References: <22512@nixpkgs.nixlore.dev> <22512.rc99764903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22512#discussion_r100003953
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dateutils/default.nix b/pkgs/tools/misc/dateutils/default.nix
> @@ -0,0 +1,19 @@
> +{ stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  version = "0.4.1";

I hope I've done that correctly, thanks.
