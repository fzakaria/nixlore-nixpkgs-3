From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amarok: add last.fm support, bump version
Date: Sun, 17 May 2020 15:15:41 +0000
Message-ID: <88016.rc426272639@nixpkgs.nixlore.dev>
In-Reply-To: <88016.patch.c2f945b43a18@nixpkgs.nixlore.dev>
References: <88016@nixpkgs.nixlore.dev> <88016.patch.c2f945b43a18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88016#discussion_r426272639
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/amarok/default.nix b/pkgs/applications/audio/amarok/default.nix
> @@ -3,21 +3,21 @@
> [...]
> -, curl, ffmpeg, gdk-pixbuf, libaio, libmtp, loudmouth, lzo, lz4, mysql57, pcre, snappy, taglib, taglib_extras
> +, curl, ffmpeg, gdk-pixbuf, libaio, liblastfm, libmtp, loudmouth, lzo, lz4, mysql57, pcre, snappy, taglib, taglib_extras
>  }:
>  
>  mkDerivation rec {
>    pname = "amarok";
> -  version = "2.9.0-20190824";
> +  version = "2.9.0-20200517";

Unless this is the real version used by the upstream, nixpkgs convention is this:
```suggestion
  version = "unstable-2020-05-17";
```
