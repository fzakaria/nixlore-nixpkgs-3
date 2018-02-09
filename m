From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] papis: init at 0.5.2 + dependencies
Date: Fri, 09 Feb 2018 16:19:10 +0000
Message-ID: <34761.rc167274468@nixpkgs.nixlore.dev>
In-Reply-To: <34761.patch.4422a70922b2@nixpkgs.nixlore.dev>
References: <34761@nixpkgs.nixlore.dev> <34761.patch.4422a70922b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34761#discussion_r167274468
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arxiv2bib/default.nix b/pkgs/development/python-modules/arxiv2bib/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    owner = "nathangrigg";
> +    repo = "arxiv2bib";
> +    rev = version;
> +    sha256 = "1kp2iyx20lpc9dv4qg5fgwf83a1wx6f7hj1ldqyncg0kn9xcrhbg";
> +  };
> +
> +  # Required for tests only
> +  buildInputs = [ mock ];

`checkInputs`
