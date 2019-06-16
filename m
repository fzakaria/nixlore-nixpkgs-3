From: "lightbulbjim" <lightbulbjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-mpv: 0.13 -> 0.16
Date: Sun, 16 Jun 2019 01:35:24 +0000
Message-ID: <63179.c502411853@nixpkgs.nixlore.dev>
In-Reply-To: <63179@nixpkgs.nixlore.dev>
References: <63179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63179#issuecomment-502411853
X-GitHub-Login: lightbulbjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was just checking this out a few hours ago. No significant changes except the repo rename:
> 
>     * https://github.com/celluloid-player/celluloid/releases/tag/v0.14
> 
>     * https://github.com/celluloid-player/celluloid/releases/tag/v0.15
> 
>     * https://github.com/celluloid-player/celluloid/releases/tag/v0.16

There is a significant bug in 0.13 where the config directory `$HOME/.config/gnome-mpv` is created with 0600 permissions, preventing saving the video position on exit (Shift + q). See https://github.com/celluloid-player/celluloid/commit/0f3c23f0d752af1eff7dec7ca95143e4b4f1eb97
