From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pastel: init at 0.5.3
Date: Tue, 17 Sep 2019 09:14:37 +0000
Message-ID: <68921.rc325062061@nixpkgs.nixlore.dev>
In-Reply-To: <68921.rc324863279@nixpkgs.nixlore.dev>
References: <68921@nixpkgs.nixlore.dev> <68921.rc324863279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68921#discussion_r325062061
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pastel/default.nix b/pkgs/applications/misc/pastel/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = version;
> +    sha256 = "0f54p3pzfp7xrwlqn61l7j41vmgcfph3bhq2khxh5apfwwdx9nng";
> +  };
> +
> +  cargoSha256 = "05yvlm7z3zfn8qd8nb9zpch9xsfzidrpyrgg2vij3h3q095mdm66";
> +
> +  nativeBuildInputs = [];
> +  buildInputs = (stdenv.lib.optional stdenv.isDarwin Security);

Fixed.
