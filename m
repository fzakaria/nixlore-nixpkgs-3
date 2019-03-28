From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsq: 0.3.5 -> 1.1.0, add nixos/nsq
Date: Thu, 28 Mar 2019 21:52:30 +0000
Message-ID: <57913.rc270213583@nixpkgs.nixlore.dev>
In-Reply-To: <57913.rc270210378@nixpkgs.nixlore.dev>
References: <57913@nixpkgs.nixlore.dev> <57913.rc270210378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57913#discussion_r270213583
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -339,6 +339,7 @@
>        rss2email = 312;
>        cockroachdb = 313;
>        zoneminder = 314;
> +      nsq = 315;

And if `DynamicUser` doesn't work, just a normal user without a static uid will work too
