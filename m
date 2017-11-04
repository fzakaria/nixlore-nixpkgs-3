From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixborg: reference implementation for upcoming RFC on hydra PR testing
Date: Sat, 04 Nov 2017 23:29:15 +0000
Message-ID: <31255.rc148944135@nixpkgs.nixlore.dev>
In-Reply-To: <31255.patch.c9c4a95fdabd@nixpkgs.nixlore.dev>
References: <31255@nixpkgs.nixlore.dev> <31255.patch.c9c4a95fdabd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31255#discussion_r148944135
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nixborg.nix b/nixos/modules/services/web-apps/nixborg.nix
> @@ -0,0 +1,209 @@
> [...]
> +        type = types.str;
> +        description = "The bot's github user account token.";
> +        example = "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa";
> +      };
> +
> +      githubSecret = mkOption {
> +        type = types.str;
> +        description = "The github webhook's secret key used for autheticating webhooks";

for _authenticating_ webhooks
