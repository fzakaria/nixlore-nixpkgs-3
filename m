From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add package for pkgdiff
Date: Thu, 31 Oct 2019 09:33:29 +0000
Message-ID: <72312.rc341033949@nixpkgs.nixlore.dev>
In-Reply-To: <72312.rc340961636@nixpkgs.nixlore.dev>
References: <72312@nixpkgs.nixlore.dev> <72312.rc340961636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72312#discussion_r341033949
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pkgdiff/default.nix b/pkgs/tools/misc/pkgdiff/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  buildInputs = [ perl ];
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  dontBuild = true;
> +
> +  makeFlags = [ "prefix=$(out)" ];

I would say, both versions are fine. It's just a matter of taste.
