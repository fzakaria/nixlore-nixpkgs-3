From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stups: init at 1.1.21
Date: Sat, 19 Oct 2019 15:43:33 +0000
Message-ID: <71389.rc336742226@nixpkgs.nixlore.dev>
In-Reply-To: <71389.patch.95a88e204484@nixpkgs.nixlore.dev>
References: <71389@nixpkgs.nixlore.dev> <71389.patch.95a88e204484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71389#discussion_r336742226
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6338,6 +6338,31 @@ in {
> [...]
> +  stups-tokens = callPackage ../development/python-modules/stups-tokens { };
> +
> +  stups-zign = callPackage ../development/python-modules/stups-zign { };
> +
> +  zalando-kubectl = callPackage ../development/python-modules/zalando-kubectl { };
> +
> +  zalando-aws-cli = callPackage ../development/python-modules/zalando-aws-cli { };
> +

please make an attempt to drop this alphabetically amongst the other packages :)
