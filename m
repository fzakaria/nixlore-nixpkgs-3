From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Improve Tiny Tiny RSS service
Date: Wed, 03 Jan 2018 09:56:20 +0000
Message-ID: <33347.rc159389070@nixpkgs.nixlore.dev>
In-Reply-To: <33347.rc159306510@nixpkgs.nixlore.dev>
References: <33347@nixpkgs.nixlore.dev> <33347.rc159306510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33347#discussion_r159389070
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -301,6 +301,7 @@
>        pykms = 282;
>        kodi = 283;
>        restya-board = 284;
> +      tt_rss = 285;

Do you have any example user ID's or services in your mind where no static uids/gids were used but automatically generated?
