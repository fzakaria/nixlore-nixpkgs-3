From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-qt: 0.2.11 -> 0.2.12
Date: Fri, 02 Aug 2019 07:12:51 +0000
Message-ID: <65762.rc310007369@nixpkgs.nixlore.dev>
In-Reply-To: <65762.patch.64e9ecd013d7@nixpkgs.nixlore.dev>
References: <65762@nixpkgs.nixlore.dev> <65762.patch.64e9ecd013d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65762#discussion_r310007369
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/qt.nix b/pkgs/applications/editors/neovim/qt.nix
> @@ -4,13 +4,13 @@
>  let
>    unwrapped = stdenv.mkDerivation rec {

shouldn't this follow the recommendation from https://github.com/NixOS/nixpkgs/issues/65399 and use the mkDerivation from qt rather than from stdenv ?
