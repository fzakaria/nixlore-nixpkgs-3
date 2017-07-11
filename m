From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ring-daemon: init at 2017-07-11
Date: Tue, 11 Jul 2017 22:15:06 +0000
Message-ID: <27311.rc126822244@nixpkgs.nixlore.dev>
In-Reply-To: <27311.rc126807763@nixpkgs.nixlore.dev>
References: <27311@nixpkgs.nixlore.dev> <27311.rc126807763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27311#discussion_r126822244
X-GitHub-Login: Radvendii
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

I had just taken out a package that was necessary. autoreconfHook works
