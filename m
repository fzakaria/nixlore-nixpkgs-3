From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brltty: 5.4 -> 5.5
Date: Sat, 24 Jun 2017 16:17:08 +0000
Message-ID: <26812.rc123880346@nixpkgs.nixlore.dev>
In-Reply-To: <26812.patch.dac2a7693a27@nixpkgs.nixlore.dev>
References: <26812@nixpkgs.nixlore.dev> <26812.patch.dac2a7693a27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26812#discussion_r123880346
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/brltty/default.nix b/pkgs/tools/misc/brltty/default.nix
> @@ -4,14 +4,12 @@ assert alsaSupport -> alsaLib != null;
> [...]
>    
>    src = fetchurl {
>      url = "http://brltty.com/archive/${name}.tar.gz";
> -    sha256 = "1993brxa76yf7z3ckax0bbmqv6jp8vjwxp19h425v4gpm0m17k7l";
> +    sha256 = "0slrqanwj9cm7ql0rpb296xq676zrc1sjyr13lh5lygp4b8qfpci";
>    };
> -
> -  patches = [ ./systemd.patch ];

why was that removed? If it is no longer necessary, please also remove the file.
