From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Barco clickshare
Date: Fri, 19 Apr 2019 15:07:16 +0000
Message-ID: <59891.rc277010176@nixpkgs.nixlore.dev>
In-Reply-To: <59891@nixpkgs.nixlore.dev>
References: <59891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59891#discussion_r277010176
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -638,6 +638,7 @@
>        rss2email = 312;
>        cockroachdb = 313;
>        zoneminder = 314;
> +      clickshare = 315;

No need to use a static gid, just define the group like `users.groups.clickshare = {}` and it will automatically be assigned a gid
