From: "mtreca" <mtreca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_gnupg: init at 0.1
Date: Tue, 25 Feb 2020 13:30:15 +0000
Message-ID: <78143.rc383877866@nixpkgs.nixlore.dev>
In-Reply-To: <78143.rc383681794@nixpkgs.nixlore.dev>
References: <78143@nixpkgs.nixlore.dev> <78143.rc383681794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78143#discussion_r383877866
X-GitHub-Login: mtreca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pam_gnupg/default.nix b/pkgs/os-specific/linux/pam_gnupg/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +with stdenv.lib;
> +
> +stdenv.mkDerivation rec {
> +  pname = "pam_gnupg";
> +  version = "0.1";
> +
> +  src = fetchurl {

Done!
