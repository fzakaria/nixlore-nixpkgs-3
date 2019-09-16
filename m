From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pastel: init at 0.5.3
Date: Mon, 16 Sep 2019 20:10:47 +0000
Message-ID: <68921.rc324863279@nixpkgs.nixlore.dev>
In-Reply-To: <68921.patch.80ddf729869f@nixpkgs.nixlore.dev>
References: <68921@nixpkgs.nixlore.dev> <68921.patch.80ddf729869f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68921#discussion_r324863279
X-GitHub-Login: alexarice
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

brackets are not needed
