From: "thmzlt" <thmzlt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hobbes: init at latest
Date: Mon, 10 Feb 2020 17:47:45 +0000
Message-ID: <79699.rc377217755@nixpkgs.nixlore.dev>
In-Reply-To: <79699.rc377207516@nixpkgs.nixlore.dev>
References: <79699@nixpkgs.nixlore.dev> <79699.rc377207516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79699#discussion_r377217755
X-GitHub-Login: thmzlt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hobbes/default.nix b/pkgs/development/tools/hobbes/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    llvm_6
> +    ncurses
> +    python27
> +    readline
> +    zlib
> +  ];
> +
> +  doCheck = true;

Builder didn't run the tests without this flag (even with the right target).
