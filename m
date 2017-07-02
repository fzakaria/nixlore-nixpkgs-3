From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scyther: init at 1.1.3
Date: Sun, 02 Jul 2017 09:54:47 +0000
Message-ID: <27006.rc125178818@nixpkgs.nixlore.dev>
In-Reply-To: <27006.rc125178502@nixpkgs.nixlore.dev>
References: <27006@nixpkgs.nixlore.dev> <27006.rc125178502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27006#discussion_r125178818
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/programming/scyther/cli.nix b/pkgs/applications/science/programming/scyther/cli.nix
> @@ -0,0 +1,26 @@
> [...]
> +  
> +  buildInputs = [
> +    glibc.static
> +    cmake
> +    flex
> +    bison
> +  ];
> +}

Thanks for the review!

Since only the drv in default.nix is intended to be used I only put meta there, it would be the same for all (internal) drvs.
