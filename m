From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hss: init at 1.0.1
Date: Sat, 20 May 2017 08:48:09 +0000
Message-ID: <25936.rc117605428@nixpkgs.nixlore.dev>
In-Reply-To: <25936.rc117604154@nixpkgs.nixlore.dev>
References: <25936@nixpkgs.nixlore.dev> <25936.rc117604154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25936#discussion_r117605428
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/hss/default.nix b/pkgs/tools/networking/hss/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +bundlerEnv rec {
> +  name = "hss-${version}";
> +  version = "1.0.1";
> +
> +  inherit ruby;
> +  gemfile  = ./Gemfile;
> +  lockfile = ./Gemfile.lock;
> +  gemset   = ./gemset.nix;

Fair enough, this seems simpler and works just the same. Thanks for the feedback :)
