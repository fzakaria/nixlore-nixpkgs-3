From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Sat, 04 May 2019 21:59:58 +0000
Message-ID: <60788.rc280996722@nixpkgs.nixlore.dev>
In-Reply-To: <60788.r233752807@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev> <60788.r233752807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#discussion_r280996722
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -339,6 +339,7 @@
>        rss2email = 312;
>        cockroachdb = 313;
>        zoneminder = 314;
> +      mastodon = 315;

Is assigning an id absolutely required for this service? We're running out and should carefully consider if a new service actually requires one before assigning.
