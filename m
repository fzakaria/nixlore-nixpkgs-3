From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libayatana-appindicator: init at 0.5.4 libayatana-indicator: init at 0.6.3 ayatana-ido: init at 0.4.90
Date: Tue, 26 May 2020 17:57:00 +0000
Message-ID: <88783.rc430601053@nixpkgs.nixlore.dev>
In-Reply-To: <88783.rc430567888@nixpkgs.nixlore.dev>
References: <88783@nixpkgs.nixlore.dev> <88783.rc430567888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88783#discussion_r430601053
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libayatana-appindicator/default.nix b/pkgs/development/libraries/libayatana-appindicator/default.nix
> @@ -0,0 +1,49 @@
> +{ stdenv, fetchFromGitHub, lib
> +, pkgconfig, autoreconfHook , gtk-doc
> +, gtkVersion ? "3"

You do what you think is best, but I would personally prefer the proposed method (and don't see the fact that it's compatible as a reason to carry around cruft in a new package).
