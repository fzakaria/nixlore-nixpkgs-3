From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] viu: init at 0.1 (fixes #60831)
Date: Sat, 04 May 2019 11:45:58 +0000
Message-ID: <60901.rc280978963@nixpkgs.nixlore.dev>
In-Reply-To: <60901.patch.b67e9f3958c4@nixpkgs.nixlore.dev>
References: <60901@nixpkgs.nixlore.dev> <60901.patch.b67e9f3958c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60901#discussion_r280978963
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/viu/default.nix b/pkgs/tools/graphics/viu/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    repo = "viu";
> +    rev = "v${version}";
> +    sha256 = "1j2sr8mhnbyzm168spzr4mk8gkjlfqh993b80sf2zv2sy83p8gfv";
> +  };
> +
> +  cargoSha256 = "14pf2xvkk9qqq9qj5agxmfl3npgy6my961yfzv7p977712kdakh3";
> +
> +  meta = with lib; {

I missed one final thing... please include `meta.platforms`. Aside from that good to go!
