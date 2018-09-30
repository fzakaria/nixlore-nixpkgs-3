From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] renoise: add mpg123 to runtime deps
Date: Sun, 30 Sep 2018 08:15:32 +0000
Message-ID: <47435.rc221451309@nixpkgs.nixlore.dev>
In-Reply-To: <47435.rc221436120@nixpkgs.nixlore.dev>
References: <47435@nixpkgs.nixlore.dev> <47435.rc221436120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47435#discussion_r221451309
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/renoise/default.nix b/pkgs/applications/audio/renoise/default.nix
> @@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
>          releasePath
>      else throw "Platform is not supported by Renoise";
>  
> -  buildInputs = [ libX11 libXext libXcursor libXrandr alsaLib libjack2 ];
> +  buildInputs = [ libX11 libXext libXcursor libXrandr alsaLib libjack2 mpg123 ];

Hmm, true, I didn't think about it. I'll modify this PR
