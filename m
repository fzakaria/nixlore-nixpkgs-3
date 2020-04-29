From: "rake5k" <rake5k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectrwm: 2.7.2 -> 3.3.0
Date: Wed, 29 Apr 2020 18:32:42 +0000
Message-ID: <86265.rc417526258@nixpkgs.nixlore.dev>
In-Reply-To: <86265.patch.68f56479e148@nixpkgs.nixlore.dev>
References: <86265@nixpkgs.nixlore.dev> <86265.patch.68f56479e148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86265#discussion_r417526258
X-GitHub-Login: rake5k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/spectrwm/default.nix b/pkgs/applications/window-managers/spectrwm/default.nix
> @@ -1,46 +1,32 @@
> [...]
>    pname = "spectrwm";
> -  version = "2.7.2";
> +  version = "3.3.0";
>  
> -  src = fetchurl {
> -    url = "https://github.com/conformal/spectrwm/archive/SPECTRWM_2_7_2.tar.gz";
> -    sha256 = "1yssqnhxlfl1b60gziqp8c5pzs1lr8p6anrnp9ga1zfdql3b7993";
> +  src = fetchFromGitHub {

As mentioned in #32997.
