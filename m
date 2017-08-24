From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: improve documentation
Date: Thu, 24 Aug 2017 06:49:58 +0000
Message-ID: <28481.rc134938500@nixpkgs.nixlore.dev>
In-Reply-To: <28481.patch.8511a3378b3a@nixpkgs.nixlore.dev>
References: <28481@nixpkgs.nixlore.dev> <28481.patch.8511a3378b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28481#discussion_r134938500
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy.nix b/nixos/modules/services/web-servers/caddy.nix
> @@ -57,10 +67,10 @@ in
>        after = [ "network-online.target" ];
>        wantedBy = [ "multi-user.target" ];
>        environment = mkIf (versionAtLeast config.system.stateVersion "17.09")
> -        { CADDYPATH = cfg.dataDir; };
> +      { CADDYPATH = cfg.dataDir; };

should be indented
