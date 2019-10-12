From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dynomite: init at 0.6.15
Date: Sat, 12 Oct 2019 21:55:03 +0000
Message-ID: <67243.rc334254643@nixpkgs.nixlore.dev>
In-Reply-To: <67243.patch.fb177879b3dd@nixpkgs.nixlore.dev>
References: <67243@nixpkgs.nixlore.dev> <67243.patch.fb177879b3dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67243#discussion_r334254643
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dynomite/default.nix b/pkgs/servers/dynomite/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    owner = "Scriptkiddi";
> +    repo = "dynomite";
> +    rev = "v${version}";
> +    sha256 = "1m2w7xfcapjx32265cnvysk4c03ns206bsg2l153vhb8r5lqn40c";
> +  };
> +
> +  buildInputs = [ libressl ];
> +  nativeBuildInputs = [autoreconfHook git ];

Please be consistent with spacing and add an additional space -> `nativeBuildInputs = [ autoreconfHook git ];`
