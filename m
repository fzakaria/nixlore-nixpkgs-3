From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-build-uncached: init at 0.1.1
Date: Mon, 11 May 2020 05:44:12 +0000
Message-ID: <87575.rc422793532@nixpkgs.nixlore.dev>
In-Reply-To: <87575.patch.021662cf1357@nixpkgs.nixlore.dev>
References: <87575@nixpkgs.nixlore.dev> <87575.patch.021662cf1357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87575#discussion_r422793532
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/nix-build-uncached/default.nix b/pkgs/development/tools/misc/nix-build-uncached/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  goPackagePath = "github.com/Mic92/nix-build-uncached";
> +
> +  src = fetchFromGitHub {
> +    owner = "Mic92";
> +    repo = "nix-build-uncached";
> +    rev = "v${version}";
> +    sha256 = "0jkpg3ab56lg2kdms9w9ka9ba89py3ajksjsi1rd3iqi74zz2mmh";
> +  };

Please also wrap: https://github.com/Mic92/nix-build-uncached/blob/master/default.nix#L12
