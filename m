From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add `gcompris` educational package
Date: Tue, 20 Mar 2018 07:28:54 +0000
Message-ID: <37377.rc175672897@nixpkgs.nixlore.dev>
In-Reply-To: <37377.patch.74de977fddc6@nixpkgs.nixlore.dev>
References: <37377@nixpkgs.nixlore.dev> <37377.patch.74de977fddc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37377#discussion_r175672897
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gcompris/default.nix b/pkgs/games/gcompris/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  name = "gcompris-${version}";
> +
> +  src = fetchurl {
> +    url = "http://gcompris.net/download/qt/src/gcompris-qt-${version}.tar.xz";
> +    sha256 = "1i5adxnhig849qxwi3c4v7r84q6agx1zxkd69fh4y7lcmq2qiaza";
> +  };
> +
> +  enableParallelBuilding = true;

cmake builds in parallel by default.
