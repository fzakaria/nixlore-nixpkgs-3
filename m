From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Improve Tiny Tiny RSS service
Date: Tue, 02 Jan 2018 20:15:31 +0000
Message-ID: <33347.rc159306510@nixpkgs.nixlore.dev>
In-Reply-To: <33347.patch.3759e9abb3f5@nixpkgs.nixlore.dev>
References: <33347@nixpkgs.nixlore.dev> <33347.patch.3759e9abb3f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33347#discussion_r159306510
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -301,6 +301,7 @@
>        pykms = 282;
>        kodi = 283;
>        restya-board = 284;
> +      tt_rss = 285;

The application directory is `chowned` on startup. Therefor it is not necessary to allocate a static uid/gid.
