From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snzip: init at 1.0.4
Date: Sun, 06 Oct 2019 17:34:18 +0000
Message-ID: <70509.rc331801014@nixpkgs.nixlore.dev>
In-Reply-To: <70509.patch.a7077637f91b@nixpkgs.nixlore.dev>
References: <70509@nixpkgs.nixlore.dev> <70509.patch.a7077637f91b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70509#discussion_r331801014
X-GitHub-Login: alexarice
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

Would it be better to use a release tarball for this reason or does this cause more problems than it solves?
