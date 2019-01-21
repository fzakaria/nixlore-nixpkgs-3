From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanomsg-python: init at 1.0.20190114
Date: Mon, 21 Jan 2019 22:18:52 +0000
Message-ID: <54075.rc249592365@nixpkgs.nixlore.dev>
In-Reply-To: <54075.patch.86b3a025e0c2@nixpkgs.nixlore.dev>
References: <54075@nixpkgs.nixlore.dev> <54075.patch.86b3a025e0c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54075#discussion_r249592365
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nanomsg-python/default.nix b/pkgs/development/python-modules/nanomsg-python/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "tonysimpson";
> +    repo = "nanomsg-python";
> +    rev = "3acd9160f90f91034d4a43ce603aaa19fbaf1f2e";
> +    sha256 = "1qgybcpmm9xxrn39alcgdcpvwphgm1glkbnwx0ljpz4nd1jsnyrl";
> +  };
> +
> +  propagatedBuildInputs = [ nanomsg ];

Why does this need to be propagated?
