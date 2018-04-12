From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brial: init at 1.2.3
Date: Thu, 12 Apr 2018 16:53:26 +0000
Message-ID: <38794.rc181150799@nixpkgs.nixlore.dev>
In-Reply-To: <38794.patch.8b5ecf9141de@nixpkgs.nixlore.dev>
References: <38794@nixpkgs.nixlore.dev> <38794.patch.8b5ecf9141de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38794#discussion_r181150799
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/brial/default.nix b/pkgs/development/libraries/science/math/brial/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    pkgconfig
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/BRiAl/BRiAl;
> +    description = "Legacy version of PolyBoRi maintained by sagemath developers";
> +    longDescription = ''
> +      M4RIE is a library for fast arithmetic with dense matrices over small finite fields of even characteristic. It uses the M4RI library, implementing the same operations over the finite field F2.

wrong `longDescription`
