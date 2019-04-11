From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] trellis, yosys, nextpnr: update
Date: Thu, 11 Apr 2019 19:54:04 +0000
Message-ID: <59237.rc274624087@nixpkgs.nixlore.dev>
In-Reply-To: <59237.rc274123329@nixpkgs.nixlore.dev>
References: <59237@nixpkgs.nixlore.dev> <59237.rc274123329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59237#discussion_r274624087
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/nextpnr/default.nix b/pkgs/development/compilers/nextpnr/default.nix
> @@ -1,11 +1,7 @@
> [...]
> -, boost, python3
> +, boost, python3, eigen
>  , icestorm, trellis
> -
> -# TODO(thoughtpolice) Currently the GUI build seems broken at runtime on my
> -# laptop (and over a remote X server on my server...), so mark it broken for
> -# now, with intent to fix later.
> -, enableGui ? false

That makes sense; I put it back.
