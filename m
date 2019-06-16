From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] mpd: 0.20.13 -> 0.21.16
Date: Sun, 16 Jun 2019 21:59:23 +0000
Message-ID: <57608.rc294102036@nixpkgs.nixlore.dev>
In-Reply-To: <57608.rc294062620@nixpkgs.nixlore.dev>
References: <57608@nixpkgs.nixlore.dev> <57608.rc294062620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57608#discussion_r294102036
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
> @@ -1,148 +1,151 @@
> [...]
> -
>  let
> -  opt = stdenv.lib.optional;
> -  mkFlag = c: f: if c then "--enable-${f}" else "--disable-${f}";
> -  major = "0.20";
> -  minor = "23";
> +  major = "0.21";
> +  minor = "9";

Makes sense, I actually don't remember why `version` was split like that.
