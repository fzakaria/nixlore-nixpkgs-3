From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sniffglue: init at 0.10.1
Date: Sat, 18 Apr 2020 17:53:29 +0000
Message-ID: <85340.rc410729140@nixpkgs.nixlore.dev>
In-Reply-To: <85340.patch.2b87ca0f9ce7@nixpkgs.nixlore.dev>
References: <85340@nixpkgs.nixlore.dev> <85340.patch.2b87ca0f9ce7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85340#discussion_r410729140
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/sniffglue/default.nix b/pkgs/tools/networking/sniffglue/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "0vyxlqwh90shihp80fk0plnkjix9i37n2dnypzyz6nx44xd5737s";
> +  };
> +
> +  cargoSha256 = "162p3a696k281cygqpl6gg4makwk2v0g2jnf1gd108dnz4jya11l";
> +
> +  buildInputs = [ libpcap libseccomp ];
> +
> +  nativeBuildInputs = [ pkgconfig ];

just a style thing, but I usually order `native` first and then `build`
