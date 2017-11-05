From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libgit2: 0.25.1 -> 0.26.0
Date: Sun, 05 Nov 2017 12:21:56 +0000
Message-ID: <31119.rc148955840@nixpkgs.nixlore.dev>
In-Reply-To: <31119.patch.62e18a947b88@nixpkgs.nixlore.dev>
References: <31119@nixpkgs.nixlore.dev> <31119.patch.62e18a947b88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31119#discussion_r148955840
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/git2/0.25.nix b/pkgs/development/libraries/git2/0.25.nix
> @@ -0,0 +1,43 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "libgit2";
> +    repo = "libgit2";
> +    rev = "v${version}";
> +    sha256 = "1jhikg0gqpdzfzhgv44ybdpm24lvgkc7ki4306lc5lvmj1s2nylj";
> +  };
> +
> +  # TODO: `cargo` (rust's package manager) surfaced a serious bug in

It probably is not necessary even here.
