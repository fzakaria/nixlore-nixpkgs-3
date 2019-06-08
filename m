From: "zopsicle" <zopsicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adrdox: init at v1.0.0
Date: Sat, 08 Jun 2019 13:36:52 +0000
Message-ID: <62739.rc291806917@nixpkgs.nixlore.dev>
In-Reply-To: <62739.rc291785908@nixpkgs.nixlore.dev>
References: <62739@nixpkgs.nixlore.dev> <62739.rc291785908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62739#discussion_r291806917
X-GitHub-Login: zopsicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/documentation/adrdox/default.nix b/pkgs/development/tools/documentation/adrdox/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  buildInputs = [ dmd ];
> +
> +  # We need a custom install phase because the makefile lacks an install
> +  # target. If a future version of adrdox gets an install target, the custom
> +  # install phase may be removed.
> +  installPhase = ''

Added.
