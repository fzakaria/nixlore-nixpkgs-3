From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-make: init at 0.19.1
Date: Wed, 15 May 2019 03:04:06 +0000
Message-ID: <61265.rc284071963@nixpkgs.nixlore.dev>
In-Reply-To: <61265.patch.c1756a0628f4@nixpkgs.nixlore.dev>
References: <61265@nixpkgs.nixlore.dev> <61265.patch.c1756a0628f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61265#discussion_r284071963
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-make/default.nix b/pkgs/development/tools/rust/cargo-make/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    owner = "sagiegurari";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "1bv5gv5zd9h0yw7wb28r0c4z9wqa6n7ac4ipd855apwz1v7sm9n3";
> +  };
> +
> +  cargoSha256 = "1l7fg1fq76g4bsyfffx338fcxvxb50qdwys8dww774k80dmdw4nh";
> +  cargoPatches = [ ./0001-cargo-lock.patch ];

Can you upload this lockfile in a gist? we try to avoid growing the size of nixpkgs.
