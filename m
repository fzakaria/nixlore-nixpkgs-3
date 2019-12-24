From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ethminer: 0.18.0-rc.0 -> 0.18.0
Date: Tue, 24 Dec 2019 22:52:42 +0000
Message-ID: <75400.rc361230432@nixpkgs.nixlore.dev>
In-Reply-To: <75400.patch.90ee16dbfc92@nixpkgs.nixlore.dev>
References: <75400@nixpkgs.nixlore.dev> <75400.patch.90ee16dbfc92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75400#discussion_r361230432
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ethminer.nix b/nixos/modules/services/misc/ethminer.nix
> @@ -102,7 +104,7 @@ in
>        script = ''
>          ${pkgs.ethminer}/bin/.ethminer-wrapped \
>            --farm-recheck ${toString cfg.recheckInterval} \
> -          --report-hashrate \
> +          --report-hr \

Same here?
