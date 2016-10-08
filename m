From: "Phreyr" <Phreyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bspwm-unstable: init at 2016-09-30
Date: Sat, 08 Oct 2016 15:40:16 +0000
Message-ID: <19347.rc82504576@nixpkgs.nixlore.dev>
In-Reply-To: <19347.rc82502361@nixpkgs.nixlore.dev>
References: <19347@nixpkgs.nixlore.dev> <19347.rc82502361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19347#discussion_r82504576
X-GitHub-Login: Phreyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/bspwm/git.nix b/pkgs/applications/window-managers/bspwm/git.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  installPhase = ''
> +    make PREFIX=$out install
> +  '';
> +
> +  meta = {
> +    description = "A tiling window manager based on binary space partitioning (git version)";
> +    homepage = http://github.com/baskerville/bspwm;

Hi @primeos. As I am still new to Nix, could you be kind enough to point me in the direction of where I would look for `inherit`?
