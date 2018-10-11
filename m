From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cozy-audiobooks: init at 0.6.3
Date: Thu, 11 Oct 2018 04:18:13 +0000
Message-ID: <47631.rc224310367@nixpkgs.nixlore.dev>
In-Reply-To: <47631.rc223928404@nixpkgs.nixlore.dev>
References: <47631@nixpkgs.nixlore.dev> <47631.rc223928404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47631#discussion_r224310367
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cozy-audiobooks/default.nix b/pkgs/applications/audio/cozy-audiobooks/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +, file
> +, cairo
> +, sqlite
> +, gettext
> +, gnome3
> +}:
> +
> +stdenv.mkDerivation rec {

okay, i changed that. who knew!
