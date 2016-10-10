From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhttpseverywhere: init at 0.1.0
Date: Mon, 10 Oct 2016 20:26:56 +0000
Message-ID: <19432.rc82676587@nixpkgs.nixlore.dev>
In-Reply-To: <19432.patch.3229de5eb557@nixpkgs.nixlore.dev>
References: <19432@nixpkgs.nixlore.dev> <19432.patch.3229de5eb557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19432#discussion_r82676587
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libhttpseverywhere/default.nix b/pkgs/development/libraries/libhttpseverywhere/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "libhttpseverywhere-${version}";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "grindhold";
> +    repo  = "libhttpseverywhere";
> +    rev = "0.1.0";

you could reuse the version here
