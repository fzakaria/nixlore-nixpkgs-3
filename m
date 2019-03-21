From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roon-server: init 100500363
Date: Thu, 21 Mar 2019 23:46:32 +0000
Message-ID: <51308.rc267997536@nixpkgs.nixlore.dev>
In-Reply-To: <51308.patch.ed65077d3b9c@nixpkgs.nixlore.dev>
References: <51308@nixpkgs.nixlore.dev> <51308.patch.ed65077d3b9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51308#discussion_r267997536
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -338,6 +338,7 @@
>        minetest = 311;
>        rss2email = 312;
>        cockroachdb = 313;
> +      roon-server = 314;

No need to allocate a static uid,gid
