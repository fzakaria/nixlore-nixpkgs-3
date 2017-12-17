From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron: 1.8.1 -> 1.7.9
Date: Sun, 17 Dec 2017 18:54:54 +0000
Message-ID: <32768.rc157376526@nixpkgs.nixlore.dev>
In-Reply-To: <32768.patch.a9d212fea4d6@nixpkgs.nixlore.dev>
References: <32768@nixpkgs.nixlore.dev> <32768.patch.a9d212fea4d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32768#discussion_r157376526
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/default.nix b/pkgs/development/tools/electron/default.nix
> @@ -18,23 +18,15 @@ let
>      src = {
>        i686-linux = fetchurl {
>          url = "https://github.com/electron/electron/releases/download/v${version}/electron-v${version}-linux-ia32.zip";
> -        sha256 = "0djqlcs4m9n9354idaqcs4cwskq2m3sf9mzvxpp4wy0a93pk78bw";
> -        name = "${name}.zip";
> +	sha256 = "0m87n7hqimg93z3m8pa1ggs69f3h5mjrsrrl7x80hxmp3w142krc";

Please fix indentation nits :-)
