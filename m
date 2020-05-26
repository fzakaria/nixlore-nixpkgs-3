From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libayatana-appindicator: init at 0.5.4 libayatana-indicator: init at 0.6.3 ayatana-ido: init at 0.4.90
Date: Tue, 26 May 2020 17:47:41 +0000
Message-ID: <88783.rc430595490@nixpkgs.nixlore.dev>
In-Reply-To: <88783.rc430567888@nixpkgs.nixlore.dev>
References: <88783@nixpkgs.nixlore.dev> <88783.rc430567888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88783#discussion_r430595490
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libayatana-appindicator/default.nix b/pkgs/development/libraries/libayatana-appindicator/default.nix
> @@ -0,0 +1,49 @@
> +{ stdenv, fetchFromGitHub, lib
> +, pkgconfig, autoreconfHook , gtk-doc
> +, gtkVersion ? "3"

I wasn't aware that these variables have conventions, I just followed what libappindicator did to be consistent; it makes sense for them both to match no, seeing as they are compatible libraries?
