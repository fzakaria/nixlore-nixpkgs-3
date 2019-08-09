From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arangodb: Add arangodb as a NixOS service
Date: Fri, 09 Aug 2019 12:42:02 +0000
Message-ID: <40167.rc312460563@nixpkgs.nixlore.dev>
In-Reply-To: <40167.rc287611534@nixpkgs.nixlore.dev>
References: <40167@nixpkgs.nixlore.dev> <40167.rc287611534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40167#discussion_r312460563
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -340,6 +340,7 @@
>        cockroachdb = 313;
>        zoneminder = 314;
>        paperless = 315;
> +      arangodb = 316;

Yeah chance is very high that this isn't needed, cc https://github.com/NixOS/nixpkgs/pull/65698
