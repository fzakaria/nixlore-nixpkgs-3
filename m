From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rsClock: init at 0.1.0
Date: Mon, 26 Aug 2019 12:44:25 +0000
Message-ID: <67467.rc317585316@nixpkgs.nixlore.dev>
In-Reply-To: <67467.patch.595b7d808d70@nixpkgs.nixlore.dev>
References: <67467@nixpkgs.nixlore.dev> <67467.patch.595b7d808d70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67467#discussion_r317585316
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rsclock/default.nix b/pkgs/applications/misc/rsclock/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "valebes";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1fpidswkgpf9yr4vxqn38livz6r3z5i0lhg7ngj9f1ki4yqxn9zh";
> +  };
> +
> +  doCheck = false;

I'm really sorry, I got confused. ``doCheck`` is false by default so this can be removed.
