From: "pandaman64" <pandaman64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qiskit: init at 0.4.15
Date: Sun, 27 May 2018 10:28:31 +0000
Message-ID: <40395.rc191071965@nixpkgs.nixlore.dev>
In-Reply-To: <40395.rc187767872@nixpkgs.nixlore.dev>
References: <40395@nixpkgs.nixlore.dev> <40395.rc187767872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40395#discussion_r191071965
X-GitHub-Login: pandaman64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qasm2image/default.nix b/pkgs/development/python-modules/qasm2image/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    cairosvg
> +    cffi
> +    qiskit
> +    svgwrite
> +  ];
> +
> +  # test doesn't pass
> +  doCheck = false;

The tests fail because PyPI's QISKit package doesn't contain tests modules.
I updated the description.
