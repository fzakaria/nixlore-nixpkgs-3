From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jelly: init at 0.1.31
Date: Sat, 14 Mar 2020 16:49:49 +0000
Message-ID: <82178.rc392602165@nixpkgs.nixlore.dev>
In-Reply-To: <82178.patch.b02ebf380935@nixpkgs.nixlore.dev>
References: <82178@nixpkgs.nixlore.dev> <82178.patch.b02ebf380935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82178#discussion_r392602165
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/jelly/default.nix b/pkgs/development/interpreters/jelly/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = "jellylanguage";
> +    rev = "70c9fd93ab009c05dc396f8cc091f72b212fb188";
> +    sha256 = "1rpclqagvigp5qhvgnjavvy463f1drshnc1mfxm6z7ygzs0l0yz6";
> +  };
> +
> +  propagatedBuildInputs = [ python3Packages.sympy ];
> +
> +  doCheck = false;

Why are checks disabled? Please add a comment.
