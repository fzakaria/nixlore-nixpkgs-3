From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptags: init at 0.3.2
Date: Tue, 14 Apr 2020 15:41:07 +0000
Message-ID: <85112.rc408238093@nixpkgs.nixlore.dev>
In-Reply-To: <85112.rc407825148@nixpkgs.nixlore.dev>
References: <85112@nixpkgs.nixlore.dev> <85112.rc407825148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85112#discussion_r408238093
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/ptags/default.nix b/pkgs/development/tools/misc/ptags/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  cargoSha256 = "1rsnb4kzfb577xw7jk0939n42sv94vvspvbz783bmpy9vl53i38k";
> +
> +  # cargoBuildFlags = lib.optionals stdenv.isLinux [ "--target=x86_64-unknown-linux-musl" ]
> +  #   ++ lib.optionals stdenv.isDarwin [ "--target=x86_64-apple-darwin" ];
> +
> +  # Failing for some reason...
> +  doCheck = false;

Thanks :)
