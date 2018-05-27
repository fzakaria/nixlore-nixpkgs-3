From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add dependencies of repology
Date: Sun, 27 May 2018 13:32:48 +0000
Message-ID: <41118.rc191076771@nixpkgs.nixlore.dev>
In-Reply-To: <41118.patch.b2317a0b870a@nixpkgs.nixlore.dev>
References: <41118@nixpkgs.nixlore.dev> <41118.patch.b2317a0b870a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41118#discussion_r191076771
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libversion/default.nix b/pkgs/development/libraries/libversion/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "repology";
> +    repo = "libversion";
> +    rev = "${version}";
> +    sha256 = "0krhfycva3l4rhac5kx6x1a6fad594i9i77vy52rwn37j62bm601";
> +  };
> +
> +  buildInputs = [ cmake ];

`nativeBuildInputs`
