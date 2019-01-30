From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/coredns: init
Date: Wed, 30 Jan 2019 12:41:04 +0000
Message-ID: <54931.rc252239053@nixpkgs.nixlore.dev>
In-Reply-To: <54931.r198055460@nixpkgs.nixlore.dev>
References: <54931@nixpkgs.nixlore.dev> <54931.r198055460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54931#discussion_r252239053
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -339,6 +339,7 @@
>        rss2email = 312;
>        cockroachdb = 313;
>        zoneminder = 314;
> +      corends = 315;

typo: you must have meant `coredns`

It's the same for the group id
