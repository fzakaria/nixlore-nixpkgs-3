From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlrobs: init at tip
Date: Sun, 01 Sep 2019 19:42:34 +0000
Message-ID: <67897.rc319772635@nixpkgs.nixlore.dev>
In-Reply-To: <67897.patch.ab5502241782@nixpkgs.nixlore.dev>
References: <67897@nixpkgs.nixlore.dev> <67897.patch.ab5502241782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67897#discussion_r319772635
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/wlrobs.nix b/pkgs/applications/video/obs-studio/wlrobs.nix
> @@ -0,0 +1,36 @@
> +# We don't have a wrapper which can supply obs-studio plugins so you have to
> +# somewhat manually install this:
> +
> +# nix-env -f . -iA wlrobs
> +# mkdir -p ~/.config/obs-studio/plugins
> +# ln -s ~/.nix-profile/share/obs/obs-plugins/wlrobs ~/.config/obs-studio/plugins/

Suggestion: some packages put this kind of useful information in `meta.longDescription` so that it is displayed on the online package search page, for example.
