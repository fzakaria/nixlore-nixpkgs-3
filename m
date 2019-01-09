From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update wavesurfer
Date: Wed, 09 Jan 2019 21:54:13 +0000
Message-ID: <53584.rc246560438@nixpkgs.nixlore.dev>
In-Reply-To: <53584.patch.d41121dcc45b@nixpkgs.nixlore.dev>
References: <53584@nixpkgs.nixlore.dev> <53584.patch.d41121dcc45b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53584#discussion_r246560438
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/audio/wavesurfer/default.nix b/pkgs/applications/misc/audio/wavesurfer/default.nix
> @@ -1,11 +1,11 @@
> [...]
>  stdenv.mkDerivation {
> -  name = "wavesurfer-1.8.5";
> +  name = "wavesurfer-1.8.8p5";
>  
>    src = fetchurl {
> -    url = https://www.speech.kth.se/wavesurfer/wavesurfer-1.8.5.tar.gz;
> -    sha256 = "1yx9s1j47cq0v40cwq2gn7bdizpw46l95ba4zl9z4gg31mfvm807";
> +    url = mirror://sourceforce/wavesurfer/wavesurfer/1.8.8p5/wavesurfer-1.8.8p5-src.tgz;

sourceforge?
