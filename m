From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snzip: init at 1.0.4
Date: Mon, 07 Oct 2019 15:03:51 +0000
Message-ID: <70509.rc332071810@nixpkgs.nixlore.dev>
In-Reply-To: <70509.rc331801014@nixpkgs.nixlore.dev>
References: <70509@nixpkgs.nixlore.dev> <70509.rc331801014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70509#discussion_r332071810
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/snzip/default.nix b/pkgs/tools/archivers/snzip/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    owner = "kubo";
> +    repo = "snzip";
> +    rev = version;
> +    sha256 = "1v8li1zv9f2g31iyi9y9zx42rjvwkaw221g60pmkbv53y667i325";
> +  };
> +
> +  buildInputs = [ snappy ];
> +  # We don't use a release tarball so we don't have a `./configure` script to

It just seems they don't offer one. See https://github.com/kubo/snzip/releases/tag/1.0.4 .
