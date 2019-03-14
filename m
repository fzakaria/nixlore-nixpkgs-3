From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sphinxcontrib-tikz: init at 0.4.6
Date: Thu, 14 Mar 2019 15:17:14 +0000
Message-ID: <57583.rc265621011@nixpkgs.nixlore.dev>
In-Reply-To: <57583.rc265505026@nixpkgs.nixlore.dev>
References: <57583@nixpkgs.nixlore.dev> <57583.rc265505026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57583#discussion_r265621011
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-tikz/default.nix b/pkgs/development/python-modules/sphinxcontrib-tikz/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  version = "0.4.6";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "4f362b11e3c2bd17d5f0f07fec03917c16fc5bbcda6fe31ee137c547ed6b03a3";
> +  };
> +
> +  propagatedBuildInputs = [ sphinx pdf2svg texLive ];

Is there an example of that? I've never seen it used. Like so? https://github.com/NixOS/nixpkgs/blob/1eca8366e8d0728636d36c6da15d706acdc50bd3/pkgs/development/python-modules/pygraphviz/default.nix#L17
