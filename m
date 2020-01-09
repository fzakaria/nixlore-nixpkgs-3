From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fresh-rss: init module
Date: Thu, 09 Jan 2020 12:12:35 +0000
Message-ID: <77354.rc364706522@nixpkgs.nixlore.dev>
In-Reply-To: <77354.rc364686387@nixpkgs.nixlore.dev>
References: <77354@nixpkgs.nixlore.dev> <77354.rc364686387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77354#discussion_r364706522
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/fresh-rss.nix b/nixos/modules/services/web-apps/fresh-rss.nix
> @@ -0,0 +1,219 @@
> [...]
> +          '';
> +        };
> +
> +        createLocally = mkOption {
> +          type = types.bool;
> +          default = true;
> +          description = ''
> +            Create the database and database user locally.

Thanks for this feedback. You are correct. Any suggestions?
