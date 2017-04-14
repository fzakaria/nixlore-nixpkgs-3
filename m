From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxqt: fix packaging errors
Date: Fri, 14 Apr 2017 20:55:27 +0000
Message-ID: <24896.rc111634534@nixpkgs.nixlore.dev>
In-Reply-To: <24896.rc111573881@nixpkgs.nixlore.dev>
References: <24896@nixpkgs.nixlore.dev> <24896.rc111573881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24896#discussion_r111634534
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxqt/core/lxqt-panel/default.nix b/pkgs/desktops/lxqt/core/lxqt-panel/default.nix
> @@ -49,6 +49,13 @@ stdenv.mkDerivation rec {
>      lxmenu-data
>    ];
>  
> +  patches = [
> +    (fetchurl {

If it is a cherry-pick from master, then leave it as is.
