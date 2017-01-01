From: "Balletie" <Balletie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pommed service: Replace broken pommed package with pommed-light
Date: Sun, 01 Jan 2017 12:41:07 +0000
Message-ID: <21267.rc94283483@nixpkgs.nixlore.dev>
In-Reply-To: <21267.rc94283307@nixpkgs.nixlore.dev>
References: <21267@nixpkgs.nixlore.dev> <21267.rc94283307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21267#discussion_r94283483
X-GitHub-Login: Balletie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pommed-light/default.nix b/pkgs/os-specific/linux/pommed-light/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    install -Dm644 pommed.1 $out/share/man/man1/pommed.1
> +
> +    # Sounds
> +    install -Dm644 pommed/data/goutte.wav $out/share/pommed/goutte.wav
> +    install -Dm644 pommed/data/click.wav $out/share/pommed/click.wav
> +  '';
> +
> +  meta = {

I have, but I don't feel like taking such a responsibility at the moment.

I will add your suggestion.
