From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m4ri: init at 20140914
Date: Thu, 12 Apr 2018 11:05:31 +0000
Message-ID: <38762.rc181043071@nixpkgs.nixlore.dev>
In-Reply-To: <38762.rc181037874@nixpkgs.nixlore.dev>
References: <38762@nixpkgs.nixlore.dev> <38762.rc181037874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38762#discussion_r181043071
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/m4ri/default.nix b/pkgs/development/libraries/science/math/m4ri/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    homepage = http://m4ri.sagemath.org/;
> +    description = "Library for matrix multiplication, reduction and inversion over GF(2)";
> +    longDescription = ''
> +      M4RIE is a library for fast arithmetic with dense matrices over small finite fields of even characteristic. It uses the M4RI library, implementing the same operations over the finite field F2.
> +    '';
> +    license = with licenses; [ gpl2 ];
> +    maintainers = with maintainers; [ timokau ];
> +    platforms = platforms.all;

No, but I know that it works on various platforms in the sage distribution (including ARM, darwin, cygwin) so I have reasonable hope that it'll work.
