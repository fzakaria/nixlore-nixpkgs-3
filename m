From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scikit-survival: init at 0.11
Date: Wed, 18 Mar 2020 18:32:11 +0000
Message-ID: <82410.rc394558253@nixpkgs.nixlore.dev>
In-Reply-To: <82410.patch.80748d278918@nixpkgs.nixlore.dev>
References: <82410@nixpkgs.nixlore.dev> <82410.patch.80748d278918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82410#discussion_r394558253
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-survival/default.nix b/pkgs/development/python-modules/scikit-survival/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  nativeBuildInputs = [
> +    git  # required for setuptools_cm
> +  ];
> +
> +  buildInputs = [
> +    setuptools_scm
> +    cython
> +  ];

these should be in nativeBuildInputs
