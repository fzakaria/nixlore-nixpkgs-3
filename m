From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Moe: init at 1.9
Date: Sun, 10 Sep 2017 08:51:37 +0000
Message-ID: <29114.rc137944055@nixpkgs.nixlore.dev>
In-Reply-To: <29114.rc137911160@nixpkgs.nixlore.dev>
References: <29114@nixpkgs.nixlore.dev> <29114.rc137911160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29114#discussion_r137944055
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/moe/default.nix b/pkgs/applications/editors/moe/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, fetchurl
> +, lzip, ncurses
> +}:
> +
> +with stdenv.lib;
> +stdenv.mkDerivation rec{

Oh I'm not sure I just thought this was a typo.
