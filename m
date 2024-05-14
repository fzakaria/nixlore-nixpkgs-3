From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] crystal: 0.26.1 and introduce 0.25.1
Date: Tue, 14 May 2024 12:08:05 +0000
Message-ID: <47166.rc1599907400@nixpkgs.nixlore.dev>
In-Reply-To: <47166.rc1599116027@nixpkgs.nixlore.dev>
References: <47166@nixpkgs.nixlore.dev> <47166.rc1599116027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47166#discussion_r1599907400
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -1,93 +1,142 @@
> [...]
> +
> +    buildFlags = [
> +      "all" "docs"
> +    ];
> +
> +    FLAGS = [
> +      "--release"
> +      "--single-module" # needed for deterministic builds

I unfortunately do not remember, sorry.

Just FYI, I'm mentoring a gsoc project to revamp the crystal support in nix so there are changes coming over the summer.
