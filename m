From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpfpm: revert #63156
Date: Mon, 01 Jul 2019 12:06:04 +0000
Message-ID: <63931.rc299010755@nixpkgs.nixlore.dev>
In-Reply-To: <63931.rc298828925@nixpkgs.nixlore.dev>
References: <63931@nixpkgs.nixlore.dev> <63931.rc298828925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63931#discussion_r299010755
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/phpfpm/pool-options.nix b/nixos/modules/services/web-servers/phpfpm/pool-options.nix
> @@ -0,0 +1,57 @@
> [...]
> +  fpmCfg = config.services.phpfpm;
> +in
> +
> +with lib; {
> +
> +  options = {
> +
> +    listen = mkOption {

@dasJ on second thought I'm going to save this for a follow up PR i have in mind.
