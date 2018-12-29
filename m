From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] gawkextlib: init at unstable
Date: Sat, 29 Dec 2018 01:01:42 +0000
Message-ID: <51721.rc244436141@nixpkgs.nixlore.dev>
In-Reply-To: <51721.rc244060273@nixpkgs.nixlore.dev>
References: <51721@nixpkgs.nixlore.dev> <51721.rc244060273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51721#discussion_r244436141
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gawk/gawkextlib.nix b/pkgs/tools/text/gawk/gawkextlib.nix
> @@ -0,0 +1,80 @@
> [...]
> +    description = "Dynamically loaded extension libraries for GNU AWK";
> +    longDescription = ''
> +        The gawkextlib project provides several extension libraries for
> +        gawk (GNU AWK), as well as libgawkextlib containing some APIs that
> +        are useful for building gawk extension libraries. These libraries
> +        enable gawk to process XML data, interact with a PostgreSQL
> +        database, use the GD graphics library, and perform unlimited
> +        precision MPFR calculations.

That might be an eventual outcome. I don't have a good idea yet of whether or not people would even use gawkextlib, so for now I just left it bundled. The main advantage I see at the moment is that Nix provides a much easier mechanism for people to try these extensions out.
