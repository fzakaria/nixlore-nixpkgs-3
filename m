From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osrm service: init
Date: Tue, 05 Dec 2017 13:45:29 +0000
Message-ID: <32261.rc154948050@nixpkgs.nixlore.dev>
In-Reply-To: <32261.rc154801037@nixpkgs.nixlore.dev>
References: <32261@nixpkgs.nixlore.dev> <32261.rc154801037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32261#discussion_r154948050
X-GitHub-Login: erictapen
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

That makes sense. I changed that.
