From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rtorrent: add service
Date: Tue, 24 Mar 2020 21:06:22 +0000
Message-ID: <83287.rc397460911@nixpkgs.nixlore.dev>
In-Reply-To: <83287.r380695975@nixpkgs.nixlore.dev>
References: <83287@nixpkgs.nixlore.dev> <83287.r380695975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83287#discussion_r397460911
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -346,6 +346,7 @@ in
>        zoneminder = 314;
>        paperless = 315;
>        #mailman = 316;  # removed 2019-08-30
> +      rtorrent = 317;

Please see https://github.com/NixOS/rfcs/blob/master/rfcs/0052-dynamic-ids.md instead.
