From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vcvrack: init at 0.5.1
Date: Tue, 06 Mar 2018 02:13:03 +0000
Message-ID: <33132.rc172390995@nixpkgs.nixlore.dev>
In-Reply-To: <33132.rc172053777@nixpkgs.nixlore.dev>
References: <33132@nixpkgs.nixlore.dev> <33132.rc172053777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33132#discussion_r172390995
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vcvrack/default.nix b/pkgs/applications/audio/vcvrack/default.nix
> @@ -0,0 +1,162 @@
> [...]
> +  curl, glew, glfw, gnome2, jansson, libsamplerate, libzip,
> +  pkgconfig, rtaudio, rtmidi,
> +  ... }:
> +
> +with stdenv.lib;
> +
> +let
> +  plugins = {

@svenkeidel Would it be Ok, if we merge this pull-request with as few further changes, because @yegortimoshenko would have to spend time on reviewing it. And when it's merged you create a pull-request ? We could also talk on irc (i'm palo in the #nixos channel)
