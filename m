From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostscript: 9.27 -> 9.50
Date: Tue, 29 Oct 2019 12:27:41 +0000
Message-ID: <72222.rc340044228@nixpkgs.nixlore.dev>
In-Reply-To: <72222.patch.40b255a27dbb@nixpkgs.nixlore.dev>
References: <72222@nixpkgs.nixlore.dev> <72222.patch.40b255a27dbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72222#discussion_r340044228
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/ghostscript/default.nix b/pkgs/misc/ghostscript/default.nix
> @@ -73,7 +55,7 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ pkgconfig autoconf ];
>    buildInputs =
> -    [ zlib expat openssl
> +    [ zlib expat openssl jbig2dec

already included
