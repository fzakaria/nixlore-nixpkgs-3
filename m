From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/colord: don't run as root
Date: Wed, 27 Mar 2019 21:00:16 +0000
Message-ID: <58458.rc269767837@nixpkgs.nixlore.dev>
In-Reply-To: <58458.rc269754583@nixpkgs.nixlore.dev>
References: <58458@nixpkgs.nixlore.dev> <58458.rc269754583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58458#discussion_r269767837
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -339,6 +339,7 @@
>        rss2email = 312;
>        cockroachdb = 313;
>        zoneminder = 314;
> +      colord = 315;

Nah, just a standard user/group without any `uid`/`gid` setting
