From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rivalcfg: init at 3.6.0
Date: Sun, 18 Aug 2019 00:05:31 +0000
Message-ID: <66534.rc314963661@nixpkgs.nixlore.dev>
In-Reply-To: <66534@nixpkgs.nixlore.dev>
References: <66534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66534#discussion_r314963661
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -640,6 +640,7 @@
>        cockroachdb = 313;
>        zoneminder = 314;
>        paperless = 315;
> +      mouse = 316;

Don't assign a static id, see https://github.com/NixOS/nixpkgs/pull/65698

Here you can just not assign one and NixOS will choose a group automatically
