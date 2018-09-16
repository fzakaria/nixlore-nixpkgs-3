From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emby: 3.4.1.0 -> 3.5.2.0
Date: Sun, 16 Sep 2018 16:10:36 +0000
Message-ID: <46724.rc217919444@nixpkgs.nixlore.dev>
In-Reply-To: <46724.patch.bd02b3352ae4@nixpkgs.nixlore.dev>
References: <46724@nixpkgs.nixlore.dev> <46724.patch.bd02b3352ae4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46724#discussion_r217919444
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/emby/default.nix b/pkgs/servers/emby/default.nix
> @@ -27,18 +27,18 @@ stdenv.mkDerivation rec {
> [...]
>        --add-flags "$out/bin/MediaBrowser.Server.Mono.exe -ffmpeg ${ffmpeg}/bin/ffmpeg -ffprobe ${ffmpeg}/bin/ffprobe"
>    '';
>  
>    meta = {
>      description = "MediaBrowser - Bring together your videos, music, photos, and live television";
> -    homepage = https://emby.media/;
> -    license = stdenv.lib.licenses.gpl2;
> +    homepage    = https://emby.media/;

Please don't align on `=`
