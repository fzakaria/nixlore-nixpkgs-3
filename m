From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termshark: init at 1.0.0
Date: Mon, 29 Apr 2019 12:56:26 +0000
Message-ID: <60417.rc279350778@nixpkgs.nixlore.dev>
In-Reply-To: <60417.patch.1c10c6891975@nixpkgs.nixlore.dev>
References: <60417@nixpkgs.nixlore.dev> <60417.patch.1c10c6891975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60417#discussion_r279350778
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/termshark/default.nix b/pkgs/tools/networking/termshark/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchFromGitHub, go }:
> +
> +stdenv.mkDerivation rec {
> +  name = "termshark-${version}";

use pname = "termshark" instead
