From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epic5: init at 2.0.1
Date: Mon, 13 Feb 2017 01:29:17 +0000
Message-ID: <22728.rc100712328@nixpkgs.nixlore.dev>
In-Reply-To: <22728.patch.1b01e8113fc9@nixpkgs.nixlore.dev>
References: <22728@nixpkgs.nixlore.dev> <22728.patch.1b01e8113fc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22728#discussion_r100712328
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/epic5/default.nix b/pkgs/applications/networking/irc/epic5/default.nix
> @@ -0,0 +1,28 @@
> +{stdenv, fetchurl, pkgs }:

Please pass in openssl and ncurses in directly instead of passing in pkgs.
