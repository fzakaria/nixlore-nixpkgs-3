From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add jackline and (updated) ocaml-dependencies
Date: Thu, 03 Nov 2016 11:18:29 +0000
Message-ID: <20090.rc86322793@nixpkgs.nixlore.dev>
In-Reply-To: <20090.patch.750342082b87@nixpkgs.nixlore.dev>
References: <20090@nixpkgs.nixlore.dev> <20090.patch.750342082b87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20090#discussion_r86322793
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/x509/default.nix b/pkgs/development/ocaml-modules/x509/default.nix
> @@ -1,28 +1,30 @@
> [...]
>    createFindlibDestdir = true;
>  
>    meta = {
>      homepage = https://github.com/mirleft/ocaml-x509;
>      description = "X509 (RFC5280) handling in OCaml";
> -    platforms = ocaml.meta.platforms or [];
> -    license = stdenv.lib.licenses.bsd2;
> +    license = stdenv.licenses.bsd2;

stdenv.licenses → stdenv.lib.licenses
