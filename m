From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imgp: init at 2.7
Date: Wed, 22 Jan 2020 07:32:07 +0000
Message-ID: <76616.rc369404294@nixpkgs.nixlore.dev>
In-Reply-To: <76616.rc369231421@nixpkgs.nixlore.dev>
References: <76616@nixpkgs.nixlore.dev> <76616.rc369231421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76616#discussion_r369404294
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/imgp/default.nix b/pkgs/applications/graphics/imgp/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  propagatedBuildInputs = [ pillow ];
> +
> +  installFlags = [
> +    "DESTDIR=$(out)"
> +    "PREFIX="
> +  ];
> +

Added.
