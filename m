From: "Peter3579" <Peter3579@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.slycot: init at 0.7.1
Date: Tue, 11 Aug 2026 08:53:15 +0000
Message-ID: <421765.rc3756522239@nixpkgs.nixlore.dev>
In-Reply-To: <421765.rc3754792836@nixpkgs.nixlore.dev>
References: <421765@nixpkgs.nixlore.dev> <421765.rc3754792836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421765#discussion_r3756522239
X-GitHub-Login: Peter3579
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260811085315.dfVSxJm5WnQX7kwl4uMU7TNrAnsH-93eOcQwFIy1DMg@z>

> diff --git a/pkgs/development/python-modules/slycot/default.nix b/pkgs/development/python-modules/slycot/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    setuptools-scm
> +  ];
> +
> +  dependencies = [
> +    blas
> +    lapack
> +    numpy
> +    scipy

Thanks for your valuable comments. I forgot to update the new licences in 0.7.0. This is now also fixed.
