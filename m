From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] ctrlr: init at 6.0.35
Date: Fri, 20 Nov 2020 06:32:05 +0000
Message-ID: <81493.rc527468571@nixpkgs.nixlore.dev>
In-Reply-To: <81493.patch.e589fa4234f3@nixpkgs.nixlore.dev>
References: <81493@nixpkgs.nixlore.dev> <81493.patch.e589fa4234f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81493#discussion_r527468571
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ctrlr/default.nix b/pkgs/applications/audio/ctrlr/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    rev = "8127356e910cd29cc09e19a3a423f2d25dc382f1";
> +    sha256 = "0by49k8yn7f8b4v320bwf0qgczmxvzwvn0wsf17v9xmhkdw9vc5n";
> +    fetchSubmodules = true;
> +  };
> +
> +  enableParallelBuilding = true;
> +
> +  patches = lib.optionals (lib.versionAtLeast version "6.0")[

Actually needed for previous release branch too
