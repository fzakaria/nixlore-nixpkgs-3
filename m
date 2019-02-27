From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hackertyper: init at 1.1
Date: Wed, 27 Feb 2019 11:04:55 +0000
Message-ID: <56401.rc260698151@nixpkgs.nixlore.dev>
In-Reply-To: <56401.patch.13835a5a4ca2@nixpkgs.nixlore.dev>
References: <56401@nixpkgs.nixlore.dev> <56401.patch.13835a5a4ca2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56401#discussion_r260698151
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hackertyper/default.nix b/pkgs/tools/misc/hackertyper/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, fetchFromGitHub, ncurses }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "hackertyper";
> +  version = "02262019";

Usually we go with YYYYMMDD since a format like MMDDYYYY may not always be an incrementing in number size, not that it matters that much for nix, it's more a convention.
