From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Cheese fixes
Date: Sat, 02 Dec 2017 16:35:14 +0000
Message-ID: <32246.rc154500273@nixpkgs.nixlore.dev>
In-Reply-To: <32246.patch.a6cd26740baa@nixpkgs.nixlore.dev>
References: <32246@nixpkgs.nixlore.dev> <32246.patch.a6cd26740baa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32246#discussion_r154500273
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/documentation/gtk-doc/default.nix b/pkgs/development/tools/documentation/gtk-doc/default.nix
> @@ -24,6 +24,11 @@ stdenv.mkDerivation rec {
>  
>    configureFlags = "--disable-scrollkeeper";
>  
> +  passthru = {

It this use of `passthru` okay?
