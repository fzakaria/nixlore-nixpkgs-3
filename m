From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xbstrap: init at 0.40
Date: Sun, 16 Aug 2026 17:20:30 +0000
Message-ID: <551905.rc3792327070@nixpkgs.nixlore.dev>
In-Reply-To: <551905.patch.32a7f2530d96@nixpkgs.nixlore.dev>
References: <551905@nixpkgs.nixlore.dev> <551905.patch.32a7f2530d96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551905#discussion_r3792327070
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260816172030.kj8Iunbakv8HSzz2ohCC7NmiOM18l_sxNB5XK-nYRJ0@z>

> diff --git a/pkgs/by-name/y4/y4/package.nix b/pkgs/by-name/y4/y4/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  build-system = [ python3Packages.hatchling ];
> +
> +  dependencies = with python3Packages; [
> +    jq
> +    pyyaml
> +  ];
> +

Please run the tests https://github.com/managarm/y4/tree/main/tests
