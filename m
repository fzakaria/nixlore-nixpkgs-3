From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pavucontrol, waybar: Use system style
Date: Sun, 17 Nov 2019 13:17:23 +0000
Message-ID: <73548.rc347136005@nixpkgs.nixlore.dev>
In-Reply-To: <73548.rc347133907@nixpkgs.nixlore.dev>
References: <73548@nixpkgs.nixlore.dev> <73548.rc347133907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73548#discussion_r347136005
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pavucontrol/default.nix b/pkgs/applications/audio/pavucontrol/default.nix
> @@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
>    buildInputs = [ libpulseaudio gtkmm3 libcanberra-gtk3 makeWrapper

Thanks, done
