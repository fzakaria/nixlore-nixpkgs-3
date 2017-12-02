From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Cheese fixes
Date: Sat, 02 Dec 2017 18:08:35 +0000
Message-ID: <32246.rc154502561@nixpkgs.nixlore.dev>
In-Reply-To: <32246.rc154500273@nixpkgs.nixlore.dev>
References: <32246@nixpkgs.nixlore.dev> <32246.rc154500273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32246#discussion_r154502561
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/documentation/gtk-doc/default.nix b/pkgs/development/tools/documentation/gtk-doc/default.nix
> @@ -24,6 +24,11 @@ stdenv.mkDerivation rec {
>  
>    configureFlags = "--disable-scrollkeeper";
>  
> +  passthru = {

I think yes.
