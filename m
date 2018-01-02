From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Improve Tiny Tiny RSS service
Date: Tue, 02 Jan 2018 20:21:38 +0000
Message-ID: <33347.rc159307567@nixpkgs.nixlore.dev>
In-Reply-To: <33347.rc159306510@nixpkgs.nixlore.dev>
References: <33347@nixpkgs.nixlore.dev> <33347.rc159306510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33347#discussion_r159307567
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

But tt_rss must be given some uid/gid somewhere anyway, right? If not here, then the user must provide it. At least that's how it works with immutable users and I'd prefer supporting immutable users seamlessly.
