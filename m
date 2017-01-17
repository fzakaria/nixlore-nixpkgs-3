From: "leemeichin" <leemeichin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubocop: init at 0.47.0
Date: Tue, 17 Jan 2017 09:17:53 +0000
Message-ID: <21934.rc96369478@nixpkgs.nixlore.dev>
In-Reply-To: <21934.rc96277621@nixpkgs.nixlore.dev>
References: <21934@nixpkgs.nixlore.dev> <21934.rc96277621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21934#discussion_r96369478
X-GitHub-Login: leemeichin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rubocop/default.nix b/pkgs/development/tools/rubocop/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  name = "rubocop-${version}";
> +  version = "0.47.0";
> +
> +  inherit ruby;
> +
> +  gemfile = ./Gemfile;
> +  lockfile = ./Gemfile.lock;
> +  gemset = ./gemset.nix;

@Mic92 @zimbatm I can make a separate PR for that if it makes sense. I suspect there will be quite a lot of deprecation warnings to start with, though.
