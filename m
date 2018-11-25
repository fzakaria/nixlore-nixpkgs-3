From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvisor: init at 2018-11-10
Date: Sun, 25 Nov 2018 11:03:30 +0000
Message-ID: <50218.rc236068961@nixpkgs.nixlore.dev>
In-Reply-To: <50218.patch.e38bc1ca129b@nixpkgs.nixlore.dev>
References: <50218@nixpkgs.nixlore.dev> <50218.patch.e38bc1ca129b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50218#discussion_r236068961
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/gvisor/default.nix b/pkgs/applications/virtualization/gvisor/default.nix
> @@ -0,0 +1,176 @@
> [...]
> +    owner = "google";
> +    repo  = "gvisor";
> +    rev   = "d97ccfa346d23d99dcbe634a10fa5d81b089100d";
> +
> +    # NOTE: this is the output of the whole fixed-output derivation, so
> +    # `nix-prefetch-git` won't work to obtain this. The easiest way is to just
> +    # change it and see what breaks :)
> +    sha256 = "1bcnq7kazbf6l5j0g82x2lvg1nbp7z70klk139dxi0jkw0j8dh3r";

This is not the expected hash. Maybe, you forgot to update it when you changed line 63.
