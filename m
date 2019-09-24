From: "rileyinman" <rileyinman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: Use repo tree as nixpkgs
Date: Tue, 24 Sep 2019 15:39:02 +0000
Message-ID: <69351.rc327688968@nixpkgs.nixlore.dev>
In-Reply-To: <69351.rc327570378@nixpkgs.nixlore.dev>
References: <69351@nixpkgs.nixlore.dev> <69351.rc327570378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69351#discussion_r327688968
X-GitHub-Login: rileyinman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/generate.sh b/pkgs/development/node-packages/generate.sh
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#! nix-shell -i bash -p nodePackages.node2nix
> +#! nix-shell -I nixpkgs=../../.. -i bash -p nodePackages.node2nix

Good point, thanks!
