From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m4rie: init at 20150908
Date: Thu, 12 Apr 2018 11:29:43 +0000
Message-ID: <38797.rc181048328@nixpkgs.nixlore.dev>
In-Reply-To: <38797.patch.7d625f6c0885@nixpkgs.nixlore.dev>
References: <38797@nixpkgs.nixlore.dev> <38797.patch.7d625f6c0885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38797#discussion_r181048328
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/m4rie/default.nix b/pkgs/development/libraries/science/math/m4rie/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    homepage = http://m4ri.sagemath.org/;
> +    description = "Library for matrix multiplication, reduction and inversion over GF(2)";
> +    longDescription = ''
> +      M4RIE is a library for fast arithmetic with dense matrices over small finite fields of even characteristic. It uses the M4RI library, implementing the same operations over the finite field F2.
> +    '';
> +    license = with licenses; [ gpl2 ];
> +    maintainers = with maintainers; [ timokau ];
> +    platforms = platforms.all;

`platforms.linux`
