From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/znc: More flexible module, cleanups
Date: Wed, 22 Aug 2018 21:03:55 +0000
Message-ID: <45470.rc212108174@nixpkgs.nixlore.dev>
In-Reply-To: <45470.rc212078416@nixpkgs.nixlore.dev>
References: <45470@nixpkgs.nixlore.dev> <45470.rc212078416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45470#discussion_r212108174
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/znc.nix b/nixos/modules/services/networking/znc.nix
> @@ -1,431 +0,0 @@
> [...]
> -        description = ''
> -          Config file as generated with `znc --makeconf` to use for the whole ZNC configuration.
> -          If specified, `confOptions` will be ignored, and this value, as-is, will be used.
> -          If left empty, a conf file with default values will be used.
> -        '';
> -      };
> -
> -      confOptions = {

Ah, didn't look at that part in depth and assumed it was compatible. So I guess good thing I forgot.
