From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustpbx: init at 0.5.2-rc
Date: Mon, 14 Dec 2026 10:19:01 +0000
Message-ID: <599123.rc4911412240@nixpkgs.nixlore.dev>
In-Reply-To: <599123.rc4911115799@nixpkgs.nixlore.dev>
References: <599123@nixpkgs.nixlore.dev> <599123.rc4911115799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599123#discussion_r4911412240
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214101901.7VHdHN32Z_S4wFvFiN2fl6U7pI-FEhyBCsnbL2hqpe8@z>

> diff --git a/pkgs/by-name/ru/rustpbx/package.nix b/pkgs/by-name/ru/rustpbx/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  doCheck = false;
> +
> +  src = fetchFromGitHub {
> +    owner = "restsend";
> +    repo = "rustpbx";
> +    rev = "d29013bf1b4020bdf320bd90aa00157b80ebbcbe";
> +    hash = "sha256-QBXSgjAddv2SfOdxBD/PEpCbnMUEg+bUT6YTgZiOwHA=";
> +  };

> \# The common `v` prefix is not used in the upstream project.

no need for this.
