From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osmid: init at 0.6.8
Date: Thu, 19 Sep 2019 10:59:09 +0000
Message-ID: <69084.rc326113284@nixpkgs.nixlore.dev>
In-Reply-To: <69084.patch.fe740624a775@nixpkgs.nixlore.dev>
References: <69084@nixpkgs.nixlore.dev> <69084.patch.fe740624a775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69084#discussion_r326113284
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/osmid/default.nix b/pkgs/applications/audio/osmid/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp {m2o,o2m} $out/bin/
> +  '';
> +
> +  meta = {
> +    homepage = https://github.com/llloret/osmid;

Please quote.
