From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rappel: init at unstable-2019-07-08
Date: Sat, 07 Sep 2019 23:42:41 +0000
Message-ID: <68282.rc321986590@nixpkgs.nixlore.dev>
In-Reply-To: <68282.rc321982357@nixpkgs.nixlore.dev>
References: <68282@nixpkgs.nixlore.dev> <68282.rc321982357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68282#discussion_r321986590
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/rappel/default.nix b/pkgs/development/misc/rappel/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    owner = "yrp604";
> +    repo = "rappel";
> +    rev = "95a776f850cf6a7c21923a2100b605408ef038de";
> +    sha256 = "0fmd15xa6hswh3x48av4g1sf6rncbiinbj7gbw1ffvqsbcfnsgcr";
> +  };
> +
> +  buildInputs = [ libedit ];
> +  nativeBuildInputs = [ clang ];

I made a PR to clean up some of the errors printed out by -Wpedantic: https://github.com/yrp604/rappel/pull/19
