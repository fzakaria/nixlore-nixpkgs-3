From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m4ri: init at 20140914
Date: Thu, 12 Apr 2018 11:10:32 +0000
Message-ID: <38762.rc181044134@nixpkgs.nixlore.dev>
In-Reply-To: <38762.patch.280b421cbb01@nixpkgs.nixlore.dev>
References: <38762@nixpkgs.nixlore.dev> <38762.patch.280b421cbb01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38762#discussion_r181044134
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/m4ri/default.nix b/pkgs/development/libraries/science/math/m4ri/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    autoreconfHook
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://malb.bitbucket.io/m4ri/;
> +    description = "Library to do fast arithmetic with dense matrices over F_2";
> +    longDescription = ''
> +      M4RIE is a library for fast arithmetic with dense matrices over small finite fields of even characteristic. It uses the M4RI library, implementing the same operations over the finite field F2.

That's still the wrong `longDescription`.
