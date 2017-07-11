From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ring-daemon: init at 2017-07-11
Date: Tue, 11 Jul 2017 22:01:31 +0000
Message-ID: <27311.rc126819869@nixpkgs.nixlore.dev>
In-Reply-To: <27311.rc126807763@nixpkgs.nixlore.dev>
References: <27311@nixpkgs.nixlore.dev> <27311.rc126807763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27311#discussion_r126819869
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/ring-daemon/default.nix b/pkgs/applications/networking/instant-messengers/ring-daemon/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +    cryptopp
> +    openssl
> +    perl
> +    libupnp
> +    speexdsp
> +  ];
> +
> +  preConfigure = ''

Keeping the working version for now makes sense.
