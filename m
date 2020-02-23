From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_gnupg: init at 0.1
Date: Sun, 23 Feb 2020 18:37:08 +0000
Message-ID: <78143.rc383027911@nixpkgs.nixlore.dev>
In-Reply-To: <78143.patch.d9d3013117db@nixpkgs.nixlore.dev>
References: <78143@nixpkgs.nixlore.dev> <78143.patch.d9d3013117db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78143#discussion_r383027911
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pam_gnupg/default.nix b/pkgs/os-specific/linux/pam_gnupg/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "pam_gnupg";
> +  version = "1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "cruegge";
> +    repo = "pam-gnupg";
> +    rev = "fbd75b720877e4cf94e852ce7e2b811feb330bb5";

Why not use https://github.com/cruegge/pam-gnupg/releases/tag/v0.1 ?
