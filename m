From: "BrockoliniMorgan" <BrockoliniMorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.slycot: init at 0.7.1
Date: Tue, 11 Aug 2026 01:52:49 +0000
Message-ID: <421765.rc3754729740@nixpkgs.nixlore.dev>
In-Reply-To: <421765.patch.164815bda4e0@nixpkgs.nixlore.dev>
References: <421765@nixpkgs.nixlore.dev> <421765.patch.164815bda4e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421765#discussion_r3754729740
X-GitHub-Login: BrockoliniMorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260811015249.buhwlxJf0xwFdBb0u31o2GkgTU3h2SBjxqLh042Whcw@z>

> diff --git a/pkgs/development/python-modules/slycot/default.nix b/pkgs/development/python-modules/slycot/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  buildPythonPackage,
> +  cmake,
> +  fetchFromGitHub,
> +  gfortran,
> +  lapack,
> +  ninja,
> +  numpy,
> +  numpydoc,

Numpydoc appears unused. It should be removed
