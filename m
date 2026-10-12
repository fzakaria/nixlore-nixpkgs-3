From: "Peter3579" <Peter3579@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.slycot: init at 0.7.1
Date: Mon, 12 Oct 2026 21:13:27 +0000
Message-ID: <421765.rc4252369593@nixpkgs.nixlore.dev>
In-Reply-To: <421765.rc4251048475@nixpkgs.nixlore.dev>
References: <421765@nixpkgs.nixlore.dev> <421765.rc4251048475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421765#discussion_r4252369593
X-GitHub-Login: Peter3579
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261012211327.G0tlj53ocAAYftcPxN9fa9qtJa4LhZ9EzBX2yIkLbjw@z>

> diff --git a/pkgs/development/python-modules/slycot/default.nix b/pkgs/development/python-modules/slycot/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    pytest-timeout
> +    pytestCheckHook
> +    scipy
> +  ];
> +
> +  postInstall = ''
> +    pythonRemoveTestsDir
> +  '';

Done.
