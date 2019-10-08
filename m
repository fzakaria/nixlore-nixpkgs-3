From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] criterion: init at version 2.3.3
Date: Tue, 08 Oct 2019 15:22:48 +0000
Message-ID: <70609.rc332577004@nixpkgs.nixlore.dev>
In-Reply-To: <70609.rc332006969@nixpkgs.nixlore.dev>
References: <70609@nixpkgs.nixlore.dev> <70609.rc332006969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70609#discussion_r332577004
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/criterion/default.nix b/pkgs/development/libraries/criterion/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +      pkg-config
> +      boxfort
> +      libcsptr
> +      dyncall
> +      nanomsg
> +    ];
> +
> +  # CMake needs a little help to find BoxFort and pkg-config

I've seen i where some people will just see if a directory exists, instead of using the `find_packge` command. I think this is alright, but it would probably be good to open a ticket upstream
