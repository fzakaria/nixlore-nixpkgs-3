From: "BerriJ" <BerriJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.secretspec: init at 0.22.0
Date: Fri, 25 Dec 2026 21:11:12 +0000
Message-ID: <601349.rc5057154935@nixpkgs.nixlore.dev>
In-Reply-To: <601349.rc5056948906@nixpkgs.nixlore.dev>
References: <601349@nixpkgs.nixlore.dev> <601349.rc5056948906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601349#discussion_r5057154935
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/secretspec/default.nix b/pkgs/development/python-modules/secretspec/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "cachix";
> +    repo = "secretspec";
> +    tag = "v${version}";
> +    hash = "sha256-87nFqYWoIu9G5gdzIkH/AsrF/cHDk6O4KG3UvFzduXw=";
> +  };
> +

Honestly I don't really know how any my quick search through a couple of python+rust packages did not yield a result which has an update script so I'm a bit lost here.
