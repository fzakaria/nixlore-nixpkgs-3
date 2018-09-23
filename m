From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradient_halide: init at 2018-08-31
Date: Sun, 23 Sep 2018 08:15:09 +0000
Message-ID: <46349.rc219691570@nixpkgs.nixlore.dev>
In-Reply-To: <46349.patch.d8e305616dda@nixpkgs.nixlore.dev>
References: <46349@nixpkgs.nixlore.dev> <46349.patch.d8e305616dda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46349#discussion_r219691570
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gradient-halide/default.nix b/pkgs/development/compilers/gradient-halide/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jrk";
> +    repo = "gradient-halide";
> +    rev = "f630dd26eb141349d147f20ace39793d5bc717d2";
> +    sha256 = "0qhk1plc4697p1livf9xz2c5aqaq6v9sx1pr0ia6x7sjkmggc9rc";
> +  };
> +
> +  patches = [ ./nix.patch ];

Do you think it would be possible to upstream some of these patches?
