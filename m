From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-good: enable jack plugin
Date: Tue, 07 Apr 2020 20:30:13 +0000
Message-ID: <84543.rc405092793@nixpkgs.nixlore.dev>
In-Reply-To: <84543.rc405026809@nixpkgs.nixlore.dev>
References: <84543@nixpkgs.nixlore.dev> <84543.rc405026809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84543#discussion_r405092793
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
> @@ -29,9 +29,7 @@
>  , mpg123
>  , twolame
>  , gtkSupport ? false, gtk3 ? null
> -  # As of writing, jack2 incurs a Qt dependency (big!) via `ffado`.
> -  # In the future we should probably split `ffado`.

Ah great, I see!
