From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] guix: init at 1.1.0
Date: Thu, 02 Apr 2020 13:17:19 +0000
Message-ID: <84004.rc402304306@nixpkgs.nixlore.dev>
In-Reply-To: <84004.rc402026050@nixpkgs.nixlore.dev>
References: <84004@nixpkgs.nixlore.dev> <84004.rc402026050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84004#discussion_r402304306
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-ssh/default.nix b/pkgs/development/guile-modules/guile-ssh/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  version = "0.12.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/artyom-poptsov/${pname}/archive/v${version}.tar.gz";
> +    sha256 = "1775zgyc1rx9n6lfwbwi0yqsf72w84db29px9n17l62r0bx11dnm";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook libtool pkgconfig texinfo which ];

Thanks, I appreciate those were all fairly obvious. Updated and rebased into the individual commits
