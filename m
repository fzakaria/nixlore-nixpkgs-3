From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piwik & piwik service: init at 3.0.4
Date: Thu, 15 Jun 2017 20:48:58 +0000
Message-ID: <26073.rc122309487@nixpkgs.nixlore.dev>
In-Reply-To: <26073.patch.55844c8380b2@nixpkgs.nixlore.dev>
References: <26073@nixpkgs.nixlore.dev> <26073.patch.55844c8380b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26073#discussion_r122309487
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/piwik.nix b/nixos/modules/services/web-apps/piwik.nix
> @@ -0,0 +1,225 @@
> [...]
> +      # NixOS PR for database setup: https://github.com/NixOS/nixpkgs/pull/6963
> +      # piwik issue for automatic piwik setup: https://github.com/piwik/piwik/issues/10257
> +      # TODO: find a nice way to do this when more NixOS MySQL and / or piwik automatic setup stuff is implemented.
> +      enable = mkOption {
> +        type = types.bool;
> +        default = false;
> +        example = true;
> +        description = ''

Note that long-form descriptions may not render very well. You can generate the nixos manual to check whether it'll look okay. You can farm out longer documentation fragments to the manual.
