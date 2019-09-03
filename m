From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlrobs: init at tip
Date: Tue, 03 Sep 2019 09:05:41 +0000
Message-ID: <67897.rc320166031@nixpkgs.nixlore.dev>
In-Reply-To: <67897.patch.ab5502241782@nixpkgs.nixlore.dev>
References: <67897@nixpkgs.nixlore.dev> <67897.patch.ab5502241782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67897#discussion_r320166031
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/wlrobs.nix b/pkgs/applications/video/obs-studio/wlrobs.nix
> @@ -0,0 +1,40 @@
> [...]
> +      There is not a wrapper which can supply obs-studio plugins so you have
> +      to install the plugin somewhat manually:
> +
> +      nix-env -iA nixos.wlrobs
> +      mkdir -p ~/.config/obs-studio/plugins
> +      ln -s ~/.nix-profile/share/obs/obs-plugins/wlrobs ~/.config/obs-studio/plugins/
> +    '';
> +    homepage = https://hg.sr.ht/~scoopta/wlrobs;

Please quote the homepage.
