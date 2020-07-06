From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] [WIP] plasma5: 5.17.5 -> 5.18.5
Date: Mon, 06 Jul 2020 15:49:53 +0000
Message-ID: <84542.rc450316226@nixpkgs.nixlore.dev>
In-Reply-To: <84542.rc443953792@nixpkgs.nixlore.dev>
References: <84542@nixpkgs.nixlore.dev> <84542.rc443953792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84542#discussion_r450316226
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/dde-kwin/default.nix b/pkgs/desktops/deepin/dde-kwin/default.nix
> @@ -133,6 +133,7 @@ mkDerivation rec {
>    passthru.updateScript = deepin.updateScript { inherit pname version src; };
>  
>    meta = with stdenv.lib; {
> +    broken = true;

Both expressions don't work. If you find one that works I'll happily put it in.
