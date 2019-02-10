From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.gita: init at 0.7.3
Date: Sun, 10 Feb 2019 23:42:37 +0000
Message-ID: <55533.rc255362894@nixpkgs.nixlore.dev>
In-Reply-To: <55533@nixpkgs.nixlore.dev>
References: <55533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55533#discussion_r255362894
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gita/default.nix b/pkgs/applications/version-management/gita/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +        sha256 = "05sv16m73slldsy73x9s4l3q0md5zpxzg9x9hm2gg6h1dfi6q1r0";
> +    };
> +
> +    pythonPath = [
> +        pyyaml
> +    ];
> +
> +    propogatedBuildInputs = pythonPath;

this line is not needed (anyway there is a typo so it already had no effect)
