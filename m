From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Dvdstyler: init at 3.0.3
Date: Tue, 07 Mar 2017 00:54:27 +0000
Message-ID: <23536.rc104564625@nixpkgs.nixlore.dev>
In-Reply-To: <23536.rc104457800@nixpkgs.nixlore.dev>
References: <23536@nixpkgs.nixlore.dev> <23536.rc104457800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23536#discussion_r104564625
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wxSVG/default.nix b/pkgs/development/libraries/wxSVG/default.nix
> @@ -27,8 +27,8 @@ stdenv.mkDerivation rec {
>      Scalable Vector Graphics (SVG) files with the wxWidgets toolkit.
>      '';
>      homepage = http://wxsvg.sourceforge.net/;
> -    license = licenses.gpl;
> -    maintainers = [ maintainers.AndersonTorres ];
> -    platforms = platforms.linux;
> +    license = with licenses; gpl2;
> +    maintainers = with  maintainers [ AndersonTorres ];

Yes, I have noted it later during my regular work. Many thanks for the corrections!
