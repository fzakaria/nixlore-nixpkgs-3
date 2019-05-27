From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] genymotion: refactor src from requireFile to fetchurl
Date: Mon, 27 May 2019 07:34:54 +0000
Message-ID: <62109.rc287677105@nixpkgs.nixlore.dev>
In-Reply-To: <62109.rc287663430@nixpkgs.nixlore.dev>
References: <62109@nixpkgs.nixlore.dev> <62109.rc287663430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62109#discussion_r287677105
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/genymotion/default.nix b/pkgs/development/mobile/genymotion/default.nix
> @@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
>    name = "genymotion-${version}";

Thanks for the suggestion. I have applied this change.
