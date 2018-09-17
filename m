From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emby: 3.4.1.0 -> 3.5.2.0
Date: Mon, 17 Sep 2018 00:41:42 +0000
Message-ID: <46724.rc217934524@nixpkgs.nixlore.dev>
In-Reply-To: <46724.rc217919444@nixpkgs.nixlore.dev>
References: <46724@nixpkgs.nixlore.dev> <46724.rc217919444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46724#discussion_r217934524
X-GitHub-Login: worldofpeace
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

I've had other contributors actually request me to do this. (I now also prefer it)
Since there still isn't really a formal style guide, I don't think this should be a problem.
