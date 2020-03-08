From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] creddump: init at 0.3
Date: Sun, 08 Mar 2020 08:28:51 +0000
Message-ID: <78483.rc389347330@nixpkgs.nixlore.dev>
In-Reply-To: <78483.rc383029877@nixpkgs.nixlore.dev>
References: <78483@nixpkgs.nixlore.dev> <78483.rc383029877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78483#discussion_r389347330
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/creddump/default.nix b/pkgs/tools/security/creddump/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "moyix";
> +    repo = "creddump";
> +    rev = "ed95e1a9a920e04733a2950f7de0ff5bdfec631c";
> +    sha256 = "1sy8r72x4c0qasg1p5wnxhfvymji2gvjx13k9qizag20fy80lcyi";
> +  };
> +
> +  dontBuild = true;

You can mark this and other conversations as resolved in order to spare other reviewers from iterating this.
