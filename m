From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thelounge: init at 3.0.1
Date: Thu, 13 Dec 2018 21:52:07 +0000
Message-ID: <51947.rc241574866@nixpkgs.nixlore.dev>
In-Reply-To: <51947@nixpkgs.nixlore.dev>
References: <51947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51947#discussion_r241574866
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -338,6 +338,7 @@
>        minetest = 311;
>        rss2email = 312;
>        cockroachdb = 313;
> +      thelounge = 314;

As this service only will allocate a few files, then become dynamic ids as well and we can remove the static allocation here.
