From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] axoloti: init at 1.0.12
Date: Sat, 26 Aug 2017 13:02:45 +0000
Message-ID: <28328.rc135388594@nixpkgs.nixlore.dev>
In-Reply-To: <28328@nixpkgs.nixlore.dev>
References: <28328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28328#discussion_r135388594
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/palemoon/default.nix b/pkgs/applications/networking/browsers/palemoon/default.nix
> @@ -5,19 +5,19 @@
>  , gtk2, hunspell, icu, libevent, libjpeg, libnotify
>  , libstartup_notification, libvpx, makeWrapper, mesa
>  , nspr, nss, pango, perl, python, libpulseaudio, sqlite
> -, unzip, xlibs, which, yasm, zip, zlib
> +, unzip, xlibs, which, yasm, zip, zlib, gcc

Please make this a separate commit.
