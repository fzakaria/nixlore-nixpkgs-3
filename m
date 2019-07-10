From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blockbook: init at 0.3.1
Date: Wed, 10 Jul 2019 08:22:55 +0000
Message-ID: <64399.rc301940780@nixpkgs.nixlore.dev>
In-Reply-To: <64399.rc301214372@nixpkgs.nixlore.dev>
References: <64399@nixpkgs.nixlore.dev> <64399.rc301214372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64399#discussion_r301940780
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/blockbook/default.nix b/pkgs/servers/blockbook/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    repo = "blockbook";
> +    rev = "v${version}";
> +    sha256 = "0qgd1f3b4vavw55mvpvwvlya39dx1c3kjsc7n46nn7kpc152jv1l";
> +  };
> +
> +  goDeps = ./deps.nix;
> +
> +  propagatedBuildInputs = [ bzip2 zlib snappy zeromq lz4 ];

Thank you, I'm still little bit fuzzy on the build inputs usage :)
