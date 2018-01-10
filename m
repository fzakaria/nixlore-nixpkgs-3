From: "jgertm" <jgertm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lumo: init
Date: Wed, 10 Jan 2018 22:40:51 +0000
Message-ID: <33691.rc160819212@nixpkgs.nixlore.dev>
In-Reply-To: <33691.rc160798685@nixpkgs.nixlore.dev>
References: <33691@nixpkgs.nixlore.dev> <33691.rc160798685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33691#discussion_r160819212
X-GitHub-Login: jgertm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clojure/lumo.nix b/pkgs/development/interpreters/clojure/lumo.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/anmonteiro/lumo/releases/download/${version}/lumo_linux64.zip";
> +    sha256 = "0p06994w48pbgy8xwc1sz3gg609ardsdhmjafdf7qk4gclyiqs5i";
> +  };
> +
> +  buildInputs = [ unzip ];
> +
> +  phases = [ "unpackPhase" "installPhase" ];

:+1:
