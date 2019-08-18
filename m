From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] castget: init at 1_2_4
Date: Sun, 18 Aug 2019 19:46:43 +0000
Message-ID: <65492.rc314999688@nixpkgs.nixlore.dev>
In-Reply-To: <65492.patch.22fe3fa48b12@nixpkgs.nixlore.dev>
References: <65492@nixpkgs.nixlore.dev> <65492.patch.22fe3fa48b12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65492#discussion_r314999688
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/castget/default.nix b/pkgs/applications/networking/feedreaders/castget/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig
> +, glib, ronn, curl, id3lib, libxml2 }:

This style is pretty unconventional. If you have a multi-line arglist, you usually put the final `}:` on a separate line. Personally I prefer to just make one line per dependency, but there is no clear consensus on that.
