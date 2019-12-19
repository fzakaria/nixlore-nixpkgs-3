From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Tebreak, minia, last, bx-python, python-lzo
Date: Thu, 19 Dec 2019 03:36:06 +0000
Message-ID: <75900.rc359673559@nixpkgs.nixlore.dev>
In-Reply-To: <75900.rc359645555@nixpkgs.nixlore.dev>
References: <75900@nixpkgs.nixlore.dev> <75900.rc359645555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75900#discussion_r359673559
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bx-python/default.nix b/pkgs/development/python-modules/bx-python/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "bxlab";
> +    repo = "bx-python";
> +    rev = "v${version}";
> +    sha256 = "1i40vmn8n83vqcpqj843riv9vp16s753jc4wc90p0cmrnhmzcv13";
> +  };
> +
> +  buildInputs = [ zlib cython ];

Thanks for the review, fixed this and the commit messages.
