From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Initial VDR integration
Date: Fri, 21 Dec 2018 13:22:11 +0000
Message-ID: <32050.rc243579383@nixpkgs.nixlore.dev>
In-Reply-To: <32050.patch.dbfecd3e9104@nixpkgs.nixlore.dev>
References: <32050@nixpkgs.nixlore.dev> <32050.patch.dbfecd3e9104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32050#discussion_r243579383
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -338,6 +338,7 @@
>        minetest = 311;
>        rss2email = 312;
>        cockroachdb = 313;
> +      vdr = 314;

not required, will be allocated on first use:

```suggestion
```
