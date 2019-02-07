From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.notedown: init at 1.5.1
Date: Thu, 07 Feb 2019 19:47:24 +0000
Message-ID: <55284.rc254841922@nixpkgs.nixlore.dev>
In-Reply-To: <55284.patch.8e998bf80ed4@nixpkgs.nixlore.dev>
References: <55284@nixpkgs.nixlore.dev> <55284.patch.8e998bf80ed4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55284#discussion_r254841922
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/notedown/default.nix b/pkgs/development/python-modules/notedown/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    notebook
> +  ];
> +
> +  meta = {
> +    homepage = https://github.com/aaren/notedown;
> +    description = "Convert IPython Notebooks to markdown (and back)";
> +    license = stdenv.lib.licenses.bsd2;
> +  };

any reason you don't want to maintain this package?
