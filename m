From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] star: init at 2.5.3a
Date: Tue, 23 Jan 2018 14:24:25 +0000
Message-ID: <34156.rc163256949@nixpkgs.nixlore.dev>
In-Reply-To: <34156.rc163093187@nixpkgs.nixlore.dev>
References: <34156@nixpkgs.nixlore.dev> <34156.rc163093187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34156#discussion_r163256949
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/star/default.nix b/pkgs/applications/science/biology/star/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    rev = version;
> +    sha256 = "1fd9xl7i1zxgsxn2qf6gz8s42g2djm29qmp6qb35d8nnxh8ns54x";
> +  };
> +
> +  buildInputs = [ zlib ];
> +
> +  buildPhase = ''
> +    cd source

Looks alright :+1:
