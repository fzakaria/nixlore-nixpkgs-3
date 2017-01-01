From: "tg-x" <tg-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd: listen on 127.0.0.1 by default
Date: Sun, 01 Jan 2017 12:46:34 +0000
Message-ID: <21505.rc94283565@nixpkgs.nixlore.dev>
In-Reply-To: <21505.rc94283486@nixpkgs.nixlore.dev>
References: <21505@nixpkgs.nixlore.dev> <21505.rc94283486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21505#discussion_r94283565
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -83,11 +83,11 @@ in {
> [...]
> -          default = "any";
> +          default = "127.0.0.1";
> +          example = "any";
>            description = ''
> -            This setting sets the address for the daemon to listen on. Careful attention
> -            should be paid if this is assigned to anything other then the default, any.
> -            This setting can deny access to control of the daemon.
> +            This setting sets the address for the daemon to listen on.

makes sense, trimmed it even further, see updated version
