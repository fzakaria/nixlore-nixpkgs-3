From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: update mailman to version 3.2.2
Date: Tue, 27 Aug 2019 19:20:51 +0000
Message-ID: <67461.rc318253808@nixpkgs.nixlore.dev>
In-Reply-To: <67461.patch.e8c49fefc557@nixpkgs.nixlore.dev>
References: <67461@nixpkgs.nixlore.dev> <67461.patch.e8c49fefc557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67461#discussion_r318253808
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -339,6 +339,7 @@
>        rss2email = 312;
>        cockroachdb = 313;
>        zoneminder = 314;
> +      mailman = 316;

No need to use static ids, see https://github.com/NixOS/nixpkgs/pull/65698
