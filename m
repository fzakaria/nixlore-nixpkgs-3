From: "xrelkd" <xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-make: init at 0.19.1
Date: Wed, 15 May 2019 03:49:49 +0000
Message-ID: <61265.rc284078011@nixpkgs.nixlore.dev>
In-Reply-To: <61265.rc284071963@nixpkgs.nixlore.dev>
References: <61265@nixpkgs.nixlore.dev> <61265.rc284071963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61265#discussion_r284078011
X-GitHub-Login: xrelkd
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

Thanks for the review.
I have uploaded the `Cargo.lock` in a gist as your suggestion.
Please review it again, if possible.
