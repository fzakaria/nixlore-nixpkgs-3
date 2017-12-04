From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osrm service: init
Date: Mon, 04 Dec 2017 22:58:14 +0000
Message-ID: <32261.rc154801037@nixpkgs.nixlore.dev>
In-Reply-To: <32261.patch.bfc3844a152d@nixpkgs.nixlore.dev>
References: <32261@nixpkgs.nixlore.dev> <32261.patch.bfc3844a152d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32261#discussion_r154801037
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/osrm.nix b/nixos/modules/services/misc/osrm.nix
> @@ -0,0 +1,85 @@
> [...]
> +    threads = mkOption {
> +      type = types.int;
> +      default = 4;
> +      description = "Number of threads to use.";
> +    };
> +
> +    algorithm = mkOption {
> +      type = types.str;

Could use an enum here
