From: "griff" <griff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/rspamd: Multiple workers, extraConfig priority & postfix integration
Date: Sun, 25 Nov 2018 03:29:48 +0000
Message-ID: <49809.rc236059628@nixpkgs.nixlore.dev>
In-Reply-To: <49809.rc236057991@nixpkgs.nixlore.dev>
References: <49809@nixpkgs.nixlore.dev> <49809.rc236057991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49809#discussion_r236059628
X-GitHub-Login: griff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/rspamd.nix b/nixos/modules/services/mail/rspamd.nix
> @@ -58,7 +59,7 @@ let
>        };
>        type = mkOption {
>          type = types.nullOr (types.enum [
> -          "normal" "controller" "fuzzy_storage" "proxy" "lua"

@grahamc I haven't changed release-notes before so can you guide me a little?

If I add back support for `type` having the value `proxy` but also then show a warning should I then add my release notes description in the `Backward Incompatibilities` section or the `Other Notable Changes` section?
