From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snakemake: init at 5.2.2
Date: Fri, 31 Aug 2018 05:30:19 +0000
Message-ID: <45730.rc214247334@nixpkgs.nixlore.dev>
In-Reply-To: <45730.patch.c49e507bbc32@nixpkgs.nixlore.dev>
References: <45730@nixpkgs.nixlore.dev> <45730.patch.c49e507bbc32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45730#discussion_r214247334
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ratelimiter/default.nix b/pkgs/development/python-modules/ratelimiter/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  buildInputs = [ pytest ];
> +
> +  checkPhase = ''
> +    py.test tests
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/RazerM/ratelimiter";

Plain URLs do not need to be quoted.
