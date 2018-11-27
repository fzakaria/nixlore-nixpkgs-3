From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xcpretty init
Date: Tue, 27 Nov 2018 20:38:43 +0000
Message-ID: <48494.rc236836859@nixpkgs.nixlore.dev>
In-Reply-To: <48494.rc236826315@nixpkgs.nixlore.dev>
References: <48494@nixpkgs.nixlore.dev> <48494.rc236826315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48494#discussion_r236836859
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcpretty/update b/pkgs/development/tools/xcpretty/update
> @@ -0,0 +1,10 @@
> +#!/usr/bin/env nix-shell
> +#! nix-shell -i bash -p bash ruby bundler bundix
> +
> +rm Gemfile.lock
> +bundler install

😮 cool
