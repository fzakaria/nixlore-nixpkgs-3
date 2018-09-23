From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mkl: init at 2019.0.117
Date: Sun, 23 Sep 2018 08:18:47 +0000
Message-ID: <47182.rc219691674@nixpkgs.nixlore.dev>
In-Reply-To: <47182.rc219681022@nixpkgs.nixlore.dev>
References: <47182@nixpkgs.nixlore.dev> <47182.rc219681022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47182#discussion_r219691674
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/mkl/default.nix b/pkgs/development/libraries/science/math/mkl/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    longDescription = ''
> +      Intel Math Kernel Library (Intel MKL) optimizes code with minimal effort
> +      for future generations of Intel processors. It is compatible with your
> +      choice of compilers, languages, operating systems, and linking and
> +      threading models.
> +    '';
> +    homepage = https://software.intel.com/en-us/mkl;
> +    license = licenses.issl;

That's fine, sorry I misunderstood.
