From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptags: init at 0.3.2
Date: Mon, 13 Apr 2020 17:57:07 +0000
Message-ID: <85112.rc407619922@nixpkgs.nixlore.dev>
In-Reply-To: <85112.rc407616217@nixpkgs.nixlore.dev>
References: <85112@nixpkgs.nixlore.dev> <85112.rc407616217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85112#discussion_r407619922
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/ptags/default.nix b/pkgs/development/tools/misc/ptags/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    sha256 = "1xr1szh4dfrcmi6s6dj791k1ix2zbv75rqkqbyb1lmh5548kywkg";
> +  };
> +
> +  cargoSha256 = "1rsnb4kzfb577xw7jk0939n42sv94vvspvbz783bmpy9vl53i38k";
> +
> +  # cargoBuildFlags = lib.optionals stdenv.isLinux [ "--target=x86_64-unknown-linux-musl" ]
> +  #   ++ lib.optionals stdenv.isDarwin [ "--target=x86_64-apple-darwin" ];
> +

Hi @jonringer :)
This has been left this intentionally, as this is a WIP, to illustrate my response to this thread (above): I would like to uncomment it, but then the build fails.
