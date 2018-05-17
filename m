From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ries: init at 2018-04-11
Date: Thu, 17 May 2018 06:59:26 +0000
Message-ID: <40614.rc188855359@nixpkgs.nixlore.dev>
In-Reply-To: <40614.patch.ea7404dcd743@nixpkgs.nixlore.dev>
References: <40614@nixpkgs.nixlore.dev> <40614.patch.ea7404dcd743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40614#discussion_r188855359
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/ries/default.nix b/pkgs/applications/science/math/ries/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    sha256 = "1h2wvd4k7f0l0i1vm9niz453xdbcs3nxccmri50qyrzzzc1b0842";
> +  };
> +
> +  makeFlags = "PREFIX=$(out)";
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://mrob.com/pub/ries/;
> +    description = "ries (or RILYBOT Inverse Equation Solver) takes any number and produces a list of equations that approximately solve to that number";

The description should not contain the name of the program / package.
