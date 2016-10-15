From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Initialize Hound package / module
Date: Sat, 15 Oct 2016 17:05:28 +0000
Message-ID: <19498.rc83536114@nixpkgs.nixlore.dev>
In-Reply-To: <19498.patch.14384f02e868@nixpkgs.nixlore.dev>
References: <19498@nixpkgs.nixlore.dev> <19498.patch.14384f02e868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19498#discussion_r83536114
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/hound/default.nix b/pkgs/development/tools/misc/hound/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    owner = "etsy";
> +    repo = "hound";
> +    sha256 = "0d4mhka7f8x8xfjrjhl5l0v06ng8kc868jrajpv5bjkxsj71nwbg";
> +  };
> +
> +  goDeps = ./deps.nix;
> +
> +  # TODO: add metadata https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes

obsolete.
