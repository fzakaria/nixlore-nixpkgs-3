From: "tetraptych" <tetraptych@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pygam: init at 0.8.0
Date: Fri, 06 Sep 2019 23:29:05 +0000
Message-ID: <68222.rc321940105@nixpkgs.nixlore.dev>
In-Reply-To: <68222.rc321929658@nixpkgs.nixlore.dev>
References: <68222@nixpkgs.nixlore.dev> <68222.rc321929658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68222#discussion_r321940105
X-GitHub-Login: tetraptych
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygam/default.nix b/pkgs/development/python-modules/pygam/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0rli8w0fgfr6mxk5cx3n6i5zafi1j0abl2nslrrdxzmjm2p03bjw";
> +  };
> +
> +  propagatedBuildInputs = [ future numpy pandas progressbar2 scipy ];
> +  checkInputs = [ pytest ];

Done!
