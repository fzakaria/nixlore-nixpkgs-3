From: "arcadio" <arcadio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] star: init at 2.5.3a
Date: Tue, 23 Jan 2018 12:03:06 +0000
Message-ID: <34156.rc163222932@nixpkgs.nixlore.dev>
In-Reply-To: <34156.rc163093187@nixpkgs.nixlore.dev>
References: <34156@nixpkgs.nixlore.dev> <34156.rc163093187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34156#discussion_r163222932
X-GitHub-Login: arcadio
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

Sure, what's the idiomatic way to do this? `sourceRoot = "source/source";`?
