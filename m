From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] castget: init at 1_2_4
Date: Sun, 18 Aug 2019 19:45:44 +0000
Message-ID: <65492.rc314999656@nixpkgs.nixlore.dev>
In-Reply-To: <65492.patch.22fe3fa48b12@nixpkgs.nixlore.dev>
References: <65492@nixpkgs.nixlore.dev> <65492.patch.22fe3fa48b12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65492#discussion_r314999656
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/castget/default.nix b/pkgs/applications/networking/feedreaders/castget/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    description = "A simple, command-line based RSS enclosure downloader";
> +    longDescription = ''
> +      castget is a simple, command-line based RSS enclosure downloader. It is
> +      primarily intended for automatic, unattended downloading of podcasts.
> +    '';
> +    homepage = "http://castget.johndal.com/";
> +    license = licenses.gpl2;
> +    platforms = platforms.linux;

Are you prepared to maintain this? If so, please add yourself as a maintainer.
