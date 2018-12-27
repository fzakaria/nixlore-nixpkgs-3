From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zafiro-icons: 0.7.7 -> 0.7.9
Date: Thu, 27 Dec 2018 04:59:03 +0000
Message-ID: <52789.rc244082890@nixpkgs.nixlore.dev>
In-Reply-To: <52789.patch.ad587caf6a45@nixpkgs.nixlore.dev>
References: <52789@nixpkgs.nixlore.dev> <52789.patch.ad587caf6a45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52789#discussion_r244082890
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/zafiro-icons/default.nix b/pkgs/data/icons/zafiro-icons/default.nix
> @@ -3,13 +3,13 @@
>  stdenv.mkDerivation rec {
>    name = "${pname}-${version}";

This isn't needed anymore.
