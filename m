From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rambox: 0.5.13 -> 0.5.17
Date: Sun, 10 Jun 2018 11:33:33 +0000
Message-ID: <41777.rc194254243@nixpkgs.nixlore.dev>
In-Reply-To: <41777.patch.1197f87349b6@nixpkgs.nixlore.dev>
References: <41777@nixpkgs.nixlore.dev> <41777.patch.1197f87349b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41777#discussion_r194254243
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rambox/hide-check-for-updates.patch b/pkgs/applications/networking/instant-messengers/rambox/hide-check-for-updates.patch
> @@ -1,35 +0,0 @@
> -https://github.com/saenzramiro/rambox/issues/1283

Now that this patch is gone, we should wrap `--without-update` option: https://github.com/saenzramiro/rambox/issues/1283, https://github.com/saenzramiro/rambox/commit/3fdd17d7d9a859db601b4747d47540ad0050d579
