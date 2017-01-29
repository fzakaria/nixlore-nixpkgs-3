From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaft: init at 0.2.9
Date: Sun, 29 Jan 2017 15:52:54 +0000
Message-ID: <22261.rc98355812@nixpkgs.nixlore.dev>
In-Reply-To: <22261.patch.9ece819ef0cf@nixpkgs.nixlore.dev>
References: <22261@nixpkgs.nixlore.dev> <22261.patch.9ece819ef0cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22261#discussion_r98355812
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/yaft/default.nix b/pkgs/applications/misc/yaft/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/{bin,share/man}
> +    DESTDIR=$out PREFIX=$out/bin/ MANPREFIX=$out/share/man/
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/uobikiemukot/yaft";
> +    description = "yet another framebuffer terminal";

The "y" in "yet" should be [capitalized](https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes).
