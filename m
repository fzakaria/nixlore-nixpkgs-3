From: "SuprDewd" <SuprDewd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-play-music-desktop-player: init at 4.2.0
Date: Thu, 09 Feb 2017 15:07:52 +0000
Message-ID: <22554.rc100326071@nixpkgs.nixlore.dev>
In-Reply-To: <22554.rc100324569@nixpkgs.nixlore.dev>
References: <22554@nixpkgs.nixlore.dev> <22554.rc100324569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22554#discussion_r100326071
X-GitHub-Login: SuprDewd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/google-play-music-desktop-player/default.nix b/pkgs/applications/audio/google-play-music-desktop-player/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +in
> +
> +stdenv.mkDerivation {
> +  name = "google-play-music-desktop-player-${version}";
> +
> +  src = fetchurl {
> +    # TODO: Replace 4.0.5 with ${version} on next version bump
> +    url = "https://github.com/MarshallOfSound/Google-Play-Music-Desktop-Player-UNOFFICIAL-/releases/download/v${version}/google-play-music-desktop-player_4.0.5_amd64.deb";

The UNOFFICIAL in the name is just to indicate that this is not an official Google product. (And there is no such product.)
