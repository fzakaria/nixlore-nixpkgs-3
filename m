From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] metabase: service module and test
Date: Fri, 09 Aug 2019 18:53:41 +0000
Message-ID: <66399.rc312608758@nixpkgs.nixlore.dev>
In-Reply-To: <66399.r273306512@nixpkgs.nixlore.dev>
References: <66399@nixpkgs.nixlore.dev> <66399.r273306512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66399#discussion_r312608758
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -640,6 +641,7 @@
>        cockroachdb = 313;
>        zoneminder = 314;
>        paperless = 315;
> +      metabase = 316;

See https://github.com/NixOS/nixpkgs/pull/65698 on why you probably should not add this.
