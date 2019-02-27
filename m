From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] candle: init at 1.1
Date: Wed, 27 Feb 2019 01:19:07 +0000
Message-ID: <56328.rc260558938@nixpkgs.nixlore.dev>
In-Reply-To: <56328.rc259686162@nixpkgs.nixlore.dev>
References: <56328@nixpkgs.nixlore.dev> <56328.rc259686162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56328#discussion_r260558938
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/candle/default.nix b/pkgs/applications/misc/candle/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    qmake
> +    buildPhase
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp Candle $out/bin/
> +  '';

> Will the generated makefile not have install section?

It doesn't.
