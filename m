From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add support for burp client/server services
Date: Mon, 14 Jun 2021 12:45:38 +0000
Message-ID: <48762.rc650914011@nixpkgs.nixlore.dev>
In-Reply-To: <48762.rc650904181@nixpkgs.nixlore.dev>
References: <48762@nixpkgs.nixlore.dev> <48762.rc650904181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48762#discussion_r650914011
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -346,6 +346,7 @@ in
>        zoneminder = 314;
>        paperless = 315;
>        #mailman = 316;  # removed 2019-08-30
> +      burp = 317;

I'm not familiar with this feature. Do you have a link I could read up on? Thanks!
