From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dashing: init at 2018-02-15
Date: Wed, 11 Apr 2018 23:23:44 +0000
Message-ID: <38813.rc180926666@nixpkgs.nixlore.dev>
In-Reply-To: <38813.patch.0f3291416404@nixpkgs.nixlore.dev>
References: <38813@nixpkgs.nixlore.dev> <38813.patch.0f3291416404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38813#discussion_r180926666
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dashing/default.nix b/pkgs/tools/misc/dashing/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    inherit rev;
> +    url = "https://github.com/technosophos/dashing";
> +    sha256 = "066njyk3c1fqqr0v6aa6knp3dnksmh6hnl9d84fgd4wzyw3ma2an";
> +  };
> +
> +  goDeps = ./deps.nix;
> +
> +  # TODO: add metadata https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes

Please add at least basic metadata! :)
