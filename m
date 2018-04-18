From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dashing: init at 2018-02-15
Date: Wed, 18 Apr 2018 16:05:22 +0000
Message-ID: <38813.rc182482881@nixpkgs.nixlore.dev>
In-Reply-To: <38813.rc182092274@nixpkgs.nixlore.dev>
References: <38813@nixpkgs.nixlore.dev> <38813.rc182092274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38813#discussion_r182482881
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dashing/default.nix b/pkgs/tools/misc/dashing/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    url = "https://github.com/technosophos/dashing";
> +    sha256 = "066njyk3c1fqqr0v6aa6knp3dnksmh6hnl9d84fgd4wzyw3ma2an";
> +  };
> +
> +  goDeps = ./deps.nix;
> +
> +  # TODO: add metadata https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
> +  meta = {

Done
