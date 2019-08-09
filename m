From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] metabase: service module and test
Date: Fri, 09 Aug 2019 18:48:13 +0000
Message-ID: <66399.rc312606803@nixpkgs.nixlore.dev>
In-Reply-To: <66399.r273305283@nixpkgs.nixlore.dev>
References: <66399@nixpkgs.nixlore.dev> <66399.r273305283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66399#discussion_r312606803
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -340,6 +340,7 @@
>        cockroachdb = 313;
>        zoneminder = 314;
>        paperless = 315;
> +      metabase = 316;

No need to assign a static id, see #65698
