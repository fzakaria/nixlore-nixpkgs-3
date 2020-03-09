From: "clkamp" <clkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] http2tcp: init at 0.5
Date: Mon, 09 Mar 2020 15:43:03 +0000
Message-ID: <81895.rc389776930@nixpkgs.nixlore.dev>
In-Reply-To: <81895.rc389175985@nixpkgs.nixlore.dev>
References: <81895@nixpkgs.nixlore.dev> <81895.rc389175985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81895#discussion_r389776930
X-GitHub-Login: clkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wsgitools/default.nix b/pkgs/development/python-modules/wsgitools/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  rev = "44bdfe2a595ce06dfda3d00ee0cf65e565c3cbea";
> +  version = "0.3postgit20190310";
> +
> +  src = fetchgit {
> +    inherit rev;
> +    url = "git://git.subdivi.de/~helmut/wsgitools.git";
> +    sha256 = "17i939zlk5k1hai51qyhm234fi7f0xc83qgh14r396khg9zsjjnw";
> +  };

For http2tcp there is already a new release, for wsgitools I have asked for one.
