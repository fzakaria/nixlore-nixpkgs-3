From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Sat, 05 Jul 2025 09:45:53 +0000
Message-ID: <371092.rc2187028437@nixpkgs.nixlore.dev>
In-Reply-To: <371092.patch.387fdf343c75@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.patch.387fdf343c75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r2187028437
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250705094553.INMv2yYFIeK0StNtN0fn1X621FsRK9uLG5SM0U4Bj5s@z>

> diff --git a/pkgs/by-name/ml/mlibc/package.nix b/pkgs/by-name/ml/mlibc/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +    sha256 = "sha256-sQaIRgJgTLEci7kEJSsiGen/0jWSsyICqB5Ynk6XNu4=";
> +  };
> +  frigg = fetchFromGitHub {
> +    owner = "managarm";
> +    repo = "frigg";
> +    rev = "ea0e9b5ea709b0c1b3e72ffc5de7019ca46ef427";
> +    sha256 = "sha256-YmnyAdSmEJxGpvKy9pXXBWnNAY6XUcJIBBjU6VSW9Q0=";
> +  };

Would there be any benefit to packaging these separately?
