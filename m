From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add licenses
Date: Wed, 17 Oct 2018 21:21:29 +0000
Message-ID: <48638.rc226099213@nixpkgs.nixlore.dev>
In-Reply-To: <48638.rc226088439@nixpkgs.nixlore.dev>
References: <48638@nixpkgs.nixlore.dev> <48638.rc226088439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48638#discussion_r226099213
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgnome-keyring/default.nix b/pkgs/development/libraries/libgnome-keyring/default.nix
> @@ -16,5 +16,6 @@ stdenv.mkDerivation {
>  
>    meta = {
>      inherit (glib.meta) platforms maintainers;
> +    license = stdenv.lib.licenses.gpl2;

I usually go by the COPYING/LICENSE files.
