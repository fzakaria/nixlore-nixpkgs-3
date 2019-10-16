From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Split pinentry flavors and enable udisks2 on install media again
Date: Wed, 16 Oct 2019 17:11:23 +0000
Message-ID: <71095.rc335601602@nixpkgs.nixlore.dev>
In-Reply-To: <71095.patch.66081ceb163b@nixpkgs.nixlore.dev>
References: <71095@nixpkgs.nixlore.dev> <71095.patch.66081ceb163b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71095#discussion_r335601602
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -290,6 +290,11 @@ mapAliases ({
>    pg_hll = postgresqlPackages.pg_hll;
>    pg_cron = postgresqlPackages.pg_cron;
>    pg_topn = postgresqlPackages.pg_topn;
> +  pinentry_curses = pinentry-curses; # added 2019-10-14
> +  pinentry_emacs = pinentry-emacs; # added 2019-10-14
> +  pinentry_gtk2 = pinentry-gtk2; # added 2019-10-14
> +  pinentry_qt = pinentry-qt; # added 2019-10-14
> +  pinentry_gnome = pinentry-gnome3; # added 2019-10-14

```suggestion
  pinentry_gnome = pinentry-gnome; # added 2019-10-14
```
