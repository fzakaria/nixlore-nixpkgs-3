From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init gerbera package and reuse mediatomb service
Date: Thu, 12 Mar 2020 19:56:18 +0000
Message-ID: <82429.rc391856934@nixpkgs.nixlore.dev>
In-Reply-To: <82429.patch.c15636597154@nixpkgs.nixlore.dev>
References: <82429@nixpkgs.nixlore.dev> <82429.patch.c15636597154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82429#discussion_r391856934
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gerbera/default.nix b/pkgs/servers/gerbera/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +, ffmpegthumbnailerSupport ? true, ffmpegthumbnailer ? null
> +, inotifySupport ? true, inotify-tools ? null
> +, jsSupport ? true, duktape ? null
> +, lastfmSupport ? false, liblastfm ? null
> +, magicSupport ? true, file ? null
> +, matroskaSupport ? true, libmatroska ? null, libebml ? null
> +, mysqlSupport ? false, mysql ? null
> +, systemdSupport ? false, systemd ? null

Seems like an odd default for NixOS... but I know there are people who don't like setting that to `true` by default... :man_shrugging:
