From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrangel : init at 4.11.7
Date: Sat, 24 Aug 2019 14:52:58 +0000
Message-ID: <67357.rc317363014@nixpkgs.nixlore.dev>
In-Reply-To: <67357.rc317243370@nixpkgs.nixlore.dev>
References: <67357@nixpkgs.nixlore.dev> <67357.rc317243370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67357#discussion_r317363014
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/sdrangel/default.nix b/pkgs/applications/radio/sdrangel/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +  qtlibs = [
> +    qtbase qtwebsockets qtmultimedia wrapQtAppsHook
> +  ];
> +  fftwlibs = [
> +    fftw fftwFloat fftwLongDouble fftwSinglePrec
> +  ];
> +
> +  codec2 = stdenv.mkDerivation {

Could you tell us why exactly does it fails? / Attach a failing build log?
