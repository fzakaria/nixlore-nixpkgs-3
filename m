From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] diff_cover: init at 1.0.2
Date: Thu, 11 Jan 2018 08:29:32 +0000
Message-ID: <33715.rc160889763@nixpkgs.nixlore.dev>
In-Reply-To: <33715.patch.a451f97d2faa@nixpkgs.nixlore.dev>
References: <33715@nixpkgs.nixlore.dev> <33715.patch.a451f97d2faa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33715#discussion_r160889763
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydocstyle/default.nix b/pkgs/development/python-modules/pydocstyle/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "15ssv8l6cvrmzgwcdzw76rnl4np3qf0dbwr1wsx76y0hc7lwsnsd";
> +  };
> +
> +  propagatedBuildInputs = [ snowballstemmer configparser ];
> +
> +  buildInputs = [ pytest pytestpep8 mock pathlib ];

checkInputs
