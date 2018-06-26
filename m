From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phonon-backend-vlc: use qt5 by default
Date: Tue, 26 Jun 2018 11:36:33 +0000
Message-ID: <42586.rc198109883@nixpkgs.nixlore.dev>
In-Reply-To: <42586.patch.d8560227926c@nixpkgs.nixlore.dev>
References: <42586@nixpkgs.nixlore.dev> <42586.patch.d8560227926c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42586#discussion_r198109883
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tomahawk/default.nix b/pkgs/applications/audio/tomahawk/default.nix
> @@ -51,5 +51,6 @@ stdenv.mkDerivation rec {
>      homepage = http://tomahawk-player.org/;
>      license = licenses.gpl3Plus;
>      platforms = platforms.all;
> +    broken = true; # 2018-06-25

How is this related to phonon-backend-vlc ?
Also, please put this in a separate commit for a clean history.
