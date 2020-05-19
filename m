From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] handbrake: allow building from checkout
Date: Tue, 19 May 2020 09:24:11 +0000
Message-ID: <88127.rc427158468@nixpkgs.nixlore.dev>
In-Reply-To: <88127.patch.423296fc3543@nixpkgs.nixlore.dev>
References: <88127@nixpkgs.nixlore.dev> <88127.patch.423296fc3543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88127#discussion_r427158468
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -30,35 +30,62 @@
> [...]
> +  gtk3 ? null,
> +  libappindicator-gtk3 ? null,
> +  libnotify ? null,
> +  gst_all_1 ? null,
> +  dbus-glib ? null,
> +  udev ? null,
> +  libgudev ? null,
> +  hicolor-icon-theme ? null,

I'd preferred to align deps to their switch or have newline separation at least so there would be visual guidance of what switch controls it.

This is a minor style question and unimportant.
