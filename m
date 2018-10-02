From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openspin: init at 2018-10-02
Date: Tue, 02 Oct 2018 03:22:21 +0000
Message-ID: <46753.rc221816624@nixpkgs.nixlore.dev>
In-Reply-To: <46753.patch.19e7ae0fac34@nixpkgs.nixlore.dev>
References: <46753@nixpkgs.nixlore.dev> <46753.patch.19e7ae0fac34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46753#discussion_r221816624
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openspin/default.nix b/pkgs/development/compilers/openspin/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "parallaxinc";
> +    repo = "OpenSpin";
> +    rev = "f3a587ed3e4f6a50b3c8d2022bbec5676afecedb";
> +    sha256 = "1knkbzdanb60cwp7mggymkhd0167lh2sb1c00d1vhw7s0s1rj96n";
> +  };
> +
> +  installPhase = ''

Maybe you could also try add install target to upstream Makefile.
