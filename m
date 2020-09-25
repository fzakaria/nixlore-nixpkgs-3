From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scryer-prolog: init at 0.8.127
Date: Fri, 25 Sep 2020 15:41:23 +0000
Message-ID: <75395.rc495073302@nixpkgs.nixlore.dev>
In-Reply-To: <75395.patch.b201f0dce09d@nixpkgs.nixlore.dev>
References: <75395@nixpkgs.nixlore.dev> <75395.patch.b201f0dce09d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75395#discussion_r495073302
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/scryer-prolog/default.nix b/pkgs/development/compilers/scryer-prolog/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    owner = "mthom";
> +    repo = "scryer-prolog";
> +    rev = "v${version}";
> +    sha256 = "0307yclslkdx6f0h0101a3da47rhz6qizf4i8q8rjh4id8wpdsn8";
> +  };
> +
> +  cargoSha256 = "0pc8j7b3mpn0q11mqx7icrqfrh05lvik4xq43qpgk8w7lf59hqqy";
> +  cargoPatches = [ ./cargo.patch ];

Can you add a comment here about why the patch is needed, hopefully with a reference to an upstream PR/issue?
