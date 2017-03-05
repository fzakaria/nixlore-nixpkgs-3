From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] phonon-gstreamer-backend: Hardcode GStreamer plugin paths
Date: Sun, 05 Mar 2017 12:52:56 +0000
Message-ID: <23504.rc104311931@nixpkgs.nixlore.dev>
In-Reply-To: <23504.rc104302072@nixpkgs.nixlore.dev>
References: <23504@nixpkgs.nixlore.dev> <23504.rc104302072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23504#discussion_r104311931
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
> @@ -182,16 +182,6 @@ in
>  
>        environment.variables = {
>          # Enable GTK applications to load SVG icons

Yes; that comment was supposed to be for `GDK_PIXBUF_MODULE_FILE` below!
