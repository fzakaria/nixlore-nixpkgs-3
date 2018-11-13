From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] ffmpeg: misc cleanups
Date: Tue, 13 Nov 2018 23:23:13 +0000
Message-ID: <50220.rc233261832@nixpkgs.nixlore.dev>
In-Reply-To: <50220.rc233046319@nixpkgs.nixlore.dev>
References: <50220@nixpkgs.nixlore.dev> <50220.rc233046319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50220#discussion_r233261832
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify/default.nix b/pkgs/applications/audio/spotify/default.nix
> @@ -23,7 +23,7 @@ let
>      curl
>      dbus
>      expat
> -    ffmpeg_0_10
> +    ffmpeg

With the symlinks I added further down in this file it does, yes. I tested locally and playing files from a local library works fine.
