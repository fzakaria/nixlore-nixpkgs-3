From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timewarrior: 1.0.0 -> 1.1.0
Date: Sat, 13 Jan 2018 16:58:59 +0000
Message-ID: <33832.rc161376506@nixpkgs.nixlore.dev>
In-Reply-To: <33832.rc161376335@nixpkgs.nixlore.dev>
References: <33832@nixpkgs.nixlore.dev> <33832.rc161376335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33832#discussion_r161376506
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/timewarrior/install-all-themes.patch b/pkgs/applications/misc/timewarrior/install-all-themes.patch
> @@ -1,27 +0,0 @@
> [...]
> -
> --install (FILES README     DESTINATION ${TIMEW_DOCDIR}/doc/themes)
> --install (FILES dark.theme DESTINATION ${TIMEW_DOCDIR}/doc/themes)
> -+install (FILES README           DESTINATION ${TIMEW_DOCDIR}/doc/themes)
> -+install (FILES dark.theme       DESTINATION ${TIMEW_DOCDIR}/doc/themes)
> -+install (FILES dark_blue.theme  DESTINATION ${TIMEW_DOCDIR}/doc/themes)
> -+install (FILES dark_green.theme DESTINATION ${TIMEW_DOCDIR}/doc/themes)
> -+install (FILES dark_red.theme   DESTINATION ${TIMEW_DOCDIR}/doc/themes)

All themes are installed correctly
