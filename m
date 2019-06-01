From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] routinator: init at 0.4.0
Date: Sat, 01 Jun 2019 01:54:25 +0000
Message-ID: <62267.rc289587753@nixpkgs.nixlore.dev>
In-Reply-To: <62267.patch.39de81af3d3d@nixpkgs.nixlore.dev>
References: <62267@nixpkgs.nixlore.dev> <62267.patch.39de81af3d3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62267#discussion_r289587753
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/routinator/default.nix b/pkgs/servers/routinator/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    sha256 = "1fj12ip2h0iprsf1ymf79c54s00qscazk69zvz04a71yqnrls89m";
> +  };
> +
> +  cargoSha256 = "1l6nbq4vdjsn6cqnzgrbhk95wds8jf9ghv1shjpm5xjigsb1yzgl";
> +
> +  meta = with stdenv.lib; {
> +    description = "An RPKI Validator written in Rust";
> +    homepage = https://github.com/NLnetLabs/routinator;

Please quote.
