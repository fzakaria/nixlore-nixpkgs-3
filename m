From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] llvm: remove 3.5, 3.8 and 4
Date: Mon, 27 Jan 2020 22:17:43 +0000
Message-ID: <77989.rc371514241@nixpkgs.nixlore.dev>
In-Reply-To: <77989.patch.ae2a5a91ddf1@nixpkgs.nixlore.dev>
References: <77989@nixpkgs.nixlore.dev> <77989.patch.ae2a5a91ddf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77989#discussion_r371514241
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/pure/default.nix b/pkgs/development/interpreters/pure/default.nix
> @@ -40,5 +40,6 @@ stdenv.mkDerivation rec {
>      platforms = with lib.platforms;
>        linux;
>      license = lib.licenses.gpl3Plus;
> +    broken = true;

please comment why it's broken.
