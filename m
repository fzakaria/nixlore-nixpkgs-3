From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texstudio: 2.12.6 -> 2.12.8
Date: Tue, 10 Apr 2018 06:41:28 +0000
Message-ID: <38663.rc180310878@nixpkgs.nixlore.dev>
In-Reply-To: <38663.patch.6353f6cebc5e@nixpkgs.nixlore.dev>
References: <38663@nixpkgs.nixlore.dev> <38663.patch.6353f6cebc5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38663#discussion_r180310878
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/texstudio/default.nix b/pkgs/applications/editors/texstudio/default.nix
> @@ -2,13 +2,13 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "texstudio";
> -  version = "2.12.6";
> +  version = "2.12.8";
>    name = "${pname}-${version}";
>    altname="Texstudio";
>  
>    src = fetchurl {

Please use `fetchFromGitHub`.
