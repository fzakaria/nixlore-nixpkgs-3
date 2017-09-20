From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nifticlib: init at 2.0.0
Date: Wed, 20 Sep 2017 21:59:10 +0000
Message-ID: <29613.rc140104022@nixpkgs.nixlore.dev>
In-Reply-To: <29613.patch.aab8f8df4bd2@nixpkgs.nixlore.dev>
References: <29613@nixpkgs.nixlore.dev> <29613.patch.aab8f8df4bd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29613#discussion_r140104022
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/biology/nifticlib/default.nix b/pkgs/development/libraries/science/biology/nifticlib/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    url    = "https://downloads.sourceforge.net/project/${pname}/${pname}/${pname}_2_0_0/${name}.tar.gz";
> +    sha256 = "123z9bwzgin5y8gi5ni8j217k7n683whjsvg0lrpii9flgk8isd3";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ zlib ];
> +
> +  checkPhase = "ctest";

good!
