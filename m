From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-upfetch: init at 0.1.0
Date: Sun, 24 Feb 2019 20:56:42 +0000
Message-ID: <56311.rc259639797@nixpkgs.nixlore.dev>
In-Reply-To: <56311.rc259637348@nixpkgs.nixlore.dev>
References: <56311@nixpkgs.nixlore.dev> <56311.rc259637348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56311#discussion_r259639797
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-upfetch/default.nix b/pkgs/tools/package-management/nix-upfetch/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +  '';
> +
> +  buildPhase = ''
> +    a2x -f manpage doc/nix-upfetch.1.asciidoc
> +  '';
> +
> +  installPhase = ''
> +    lib=$out/lib/${pname}

I have limited Makefile experience, what would this gain me? If it's worth doing, could you maybe give an example of what you have in mind?
