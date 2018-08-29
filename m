From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hhvm: mark as broken
Date: Wed, 29 Aug 2018 13:10:34 +0000
Message-ID: <45745.rc213668976@nixpkgs.nixlore.dev>
In-Reply-To: <45745.patch.f23c7658271e@nixpkgs.nixlore.dev>
References: <45745@nixpkgs.nixlore.dev> <45745.patch.f23c7658271e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45745#discussion_r213668976
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/hhvm/default.nix b/pkgs/development/compilers/hhvm/default.nix
> @@ -63,5 +63,6 @@ stdenv.mkDerivation rec {
>      license     = "PHP/Zend";
>      platforms   = [ "x86_64-linux" ];
>      maintainers = [ stdenv.lib.maintainers.thoughtpolice ];
> +    broken = true;

We usually also put a timestamp when it broke approximately.
