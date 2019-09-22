From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lokinet: init at 0.8.1 // loki-mq: init at 1.2.2
Date: Sun, 22 Sep 2019 00:18:49 +0000
Message-ID: <69175.rc326878345@nixpkgs.nixlore.dev>
In-Reply-To: <69175.r291484408@nixpkgs.nixlore.dev>
References: <69175@nixpkgs.nixlore.dev> <69175.r291484408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69175#discussion_r326878345
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -341,6 +341,7 @@
>        zoneminder = 314;
>        paperless = 315;
>        #mailman = 316;  # removed 2019-08-30
> +      lokinet = 317;

See https://github.com/NixOS/rfcs/pull/52 for why this isn't a good idea.
