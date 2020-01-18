From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.seqnmf: init at 0.1.2
Date: Sat, 18 Jan 2020 03:07:01 +0000
Message-ID: <77874.rc368201977@nixpkgs.nixlore.dev>
In-Reply-To: <77874.patch.73f96037c749@nixpkgs.nixlore.dev>
References: <77874@nixpkgs.nixlore.dev> <77874.patch.73f96037c749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77874#discussion_r368201977
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/seqnmf/default.nix b/pkgs/development/python-modules/seqnmf/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    numpy
> +    matplotlib
> +    scipy
> +    seaborn
> +  ];
> +
> +  # no tests
> +  doCheck=false;

looking at https://github.com/ejolly/seqnmf, it looks like they don't have any tests, and haven't had an update in 18+ months :(
