From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qiskit: init at 0.4.15
Date: Mon, 28 May 2018 06:32:18 +0000
Message-ID: <40395.rc191121125@nixpkgs.nixlore.dev>
In-Reply-To: <40395.patch.1642e85877a5@nixpkgs.nixlore.dev>
References: <40395@nixpkgs.nixlore.dev> <40395.patch.1642e85877a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40395#discussion_r191121125
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qasm2image/default.nix b/pkgs/development/python-modules/qasm2image/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    svgwrite
> +  ];
> +
> +  checkInputs = [
> +    colorama
> +  ];
> +  checkPhase = ''
> +    python3 tests/launch_tests.py

${python.interpreter}
