From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-autosuggestions: init at 0.3.3
Date: Tue, 10 Jan 2017 23:58:00 +0000
Message-ID: <21792.rc95485698@nixpkgs.nixlore.dev>
In-Reply-To: <21792.patch.7c62e126ec52@nixpkgs.nixlore.dev>
References: <21792@nixpkgs.nixlore.dev> <21792.patch.7c62e126ec52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21792#discussion_r95485698
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh-autosuggestions/default.nix b/pkgs/shells/zsh-autosuggestions/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  version = "0.3.3";
> +
> +in
> +
> +stdenv.mkDerivation rec {
> +  name = "${pkgName}-${version}";
> +
> +  src = fetchurl {

fetchFromGitHub can be used here.
