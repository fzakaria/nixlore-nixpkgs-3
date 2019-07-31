From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] croc: init at 6.1.1
Date: Wed, 31 Jul 2019 08:42:25 +0000
Message-ID: <65622.rc309102927@nixpkgs.nixlore.dev>
In-Reply-To: <65622.patch.4fa644bceca4@nixpkgs.nixlore.dev>
References: <65622@nixpkgs.nixlore.dev> <65622.patch.4fa644bceca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65622#discussion_r309102927
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/croc/default.nix b/pkgs/tools/networking/croc/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  modSha256 = "026m3hc2imna7bf4jpqm7yq6mr4l5is2crsx1vxdpr4h0n6z0v3i";
> +  subPackages = [ "." ];
> +
> +  meta = with stdenv.lib; {
> +    description     = "Easily and securely send things from one computer to another. Written in Go";
> +    homepage        =  https://schollz.com/software/croc6;

This is technically a blog post, so I think https://github.com/schollz/croc is actually the homepage.
