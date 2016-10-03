From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentracker: init module
Date: Mon, 03 Oct 2016 09:09:38 +0000
Message-ID: <19176.rc81514131@nixpkgs.nixlore.dev>
In-Reply-To: <19176.rc81480435@nixpkgs.nixlore.dev>
References: <19176@nixpkgs.nixlore.dev> <19176.rc81480435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19176#discussion_r81514131
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/opentracker.nix b/nixos/modules/services/torrent/opentracker.nix
> @@ -0,0 +1,73 @@
> [...]
> +      description = ''
> +        Configuration Arguments for opentracker
> +        See https://erdgeist.org/arts/software/opentracker/ for all params
> +      '';
> +      default = "";
> +    };
> +
> +    user = mkOption {

you are right, the code before transfer this PR didn't use another use but i figured it would be `in line` with all the other modules in nixpkgs.
