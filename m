From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] genymotion: refactor src from requireFile to fetchurl
Date: Mon, 27 May 2019 06:38:56 +0000
Message-ID: <62109.rc287662801@nixpkgs.nixlore.dev>
In-Reply-To: <62109.patch.4b46acd49882@nixpkgs.nixlore.dev>
References: <62109@nixpkgs.nixlore.dev> <62109.patch.4b46acd49882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62109#discussion_r287662801
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/genymotion/default.nix b/pkgs/development/mobile/genymotion/default.nix
> @@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
>    name = "genymotion-${version}";

while at it you could use pname = "genymotion" here instead of name
