From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piwik & piwik service: init at 3.0.4
Date: Fri, 16 Jun 2017 20:36:56 +0000
Message-ID: <26073.rc122528659@nixpkgs.nixlore.dev>
In-Reply-To: <26073.rc122309487@nixpkgs.nixlore.dev>
References: <26073@nixpkgs.nixlore.dev> <26073.rc122309487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26073#discussion_r122528659
X-GitHub-Login: florianjacob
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

You are right, it renders quite bad.

So it would be ok to include a new manual section like II.Configuration > 22. piwik for that longer part? I was struggeling to find a good place for this, but now I see this long description isn't one.
