From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3lock-color: 2.7-2016-09-17 -> 2.7-2017-04-01; Closes #24450
Date: Fri, 31 Mar 2017 02:09:49 +0000
Message-ID: <24493.rc109075795@nixpkgs.nixlore.dev>
In-Reply-To: <24493.patch.daab7c193f92@nixpkgs.nixlore.dev>
References: <24493@nixpkgs.nixlore.dev> <24493.patch.daab7c193f92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24493#discussion_r109075795
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/lock-color.nix b/pkgs/applications/window-managers/i3/lock-color.nix
> @@ -1,18 +1,18 @@
> [...]
>  , xcbutilimage, pam, libX11, libev, cairo, libxkbcommon, libxkbfile }:
>  
>  stdenv.mkDerivation rec {
> -  rev = "c8e1aece7301c3c6481bf2f695734f8d273f252e";
> -  version = "2.7-2016-09-17";
> +  version = "2.8";
>    name = "i3lock-color-${version}";
> -  src = fetchFromGitHub {

Does this not turn this whole thing into a different piece of software?
Now you pull `i3lock` without the colour extensions from `i3lock-color`.
