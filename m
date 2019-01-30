From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/coredns: init
Date: Wed, 30 Jan 2019 21:10:13 +0000
Message-ID: <54931.rc252438658@nixpkgs.nixlore.dev>
In-Reply-To: <54931.rc252436696@nixpkgs.nixlore.dev>
References: <54931@nixpkgs.nixlore.dev> <54931.rc252436696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54931#discussion_r252438658
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -339,6 +339,7 @@
>        rss2email = 312;
>        cockroachdb = 313;
>        zoneminder = 314;
> +      coredns = 315;

An example: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/xrdp.nix
