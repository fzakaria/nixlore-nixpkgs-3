From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scopes: init
Date: Wed, 25 Nov 2020 22:31:32 +0000
Message-ID: <61209.rc530675336@nixpkgs.nixlore.dev>
In-Reply-To: <61209.patch.4c01df68b630@nixpkgs.nixlore.dev>
References: <61209@nixpkgs.nixlore.dev> <61209.patch.4c01df68b630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61209#discussion_r530675336
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/scopes/default.nix b/pkgs/development/compilers/scopes/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    repo = "scopes";
> +    rev = "bd29af1";
> +    sha256 = "0czhww3mpznapqv9y2sy3ilfzd7q9580scmlvdjz357fkvyr4pra";
> +  };
> +
> +  nativeBuildInputs = [ genie spirv-tools spirv-cross ];
> +
> +  buildInputs = [ llvm clang-unwrapped ];

Aren't those also native build inputs?
