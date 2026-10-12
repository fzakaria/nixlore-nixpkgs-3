From: "Peter3579" <Peter3579@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.slycot: init at 0.7.1
Date: Mon, 12 Oct 2026 21:10:50 +0000
Message-ID: <421765.rc4252351265@nixpkgs.nixlore.dev>
In-Reply-To: <421765.rc4251054352@nixpkgs.nixlore.dev>
References: <421765@nixpkgs.nixlore.dev> <421765.rc4251054352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421765#discussion_r4252351265
X-GitHub-Login: Peter3579
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261012211050.OurWhP4-49YfENeVYe9AYy8ZAVadHB6kxUAE3ALKAek@z>

> diff --git a/pkgs/development/python-modules/slycot/default.nix b/pkgs/development/python-modules/slycot/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +  };
> +
> +  build-system = [
> +    ninja
> +    scikit-build-core
> +    setuptools-scm
> +  ];
> +  pyproject = true;

pyproject moved.  Done.
