From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gstreamer 1.16.1
Date: Wed, 13 Nov 2019 23:02:22 +0000
Message-ID: <70690.rc346049477@nixpkgs.nixlore.dev>
In-Reply-To: <70690.patch.ca789d36fff4@nixpkgs.nixlore.dev>
References: <70690@nixpkgs.nixlore.dev> <70690.patch.ca789d36fff4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70690#discussion_r346049477
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/libav/default.nix b/pkgs/development/libraries/gstreamer/libav/default.nix
> @@ -1,43 +1,46 @@
> [...]
> -    ++ optional withSystemLibav libav
> -    ;
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    gettext
> +    pkgconfig
> +    python

Is this python3?
