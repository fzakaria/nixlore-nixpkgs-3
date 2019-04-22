From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden_rs: init at 1.8.0
Date: Mon, 22 Apr 2019 23:00:41 +0000
Message-ID: <55413.rc277466889@nixpkgs.nixlore.dev>
In-Reply-To: <55413.rc255272911@nixpkgs.nixlore.dev>
References: <55413@nixpkgs.nixlore.dev> <55413.rc255272911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55413#discussion_r277466889
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -638,6 +639,7 @@
>        rss2email = 312;
>        cockroachdb = 313;
>        zoneminder = 314;
> +      bitwarden_rs = 315;

Ah, I did not know this, so it would be safe to remove `uid`/`gid` in `extraUsers`/`extraGroups` and remove the entries in `ids.nix`?
