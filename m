From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python: qiskit: 0.6.1 -> 0.7.3
Date: Wed, 20 Feb 2019 12:18:13 +0000
Message-ID: <56078.rc258455411@nixpkgs.nixlore.dev>
In-Reply-To: <56078.patch.d3012ffe0728@nixpkgs.nixlore.dev>
References: <56078@nixpkgs.nixlore.dev> <56078.patch.d3012ffe0728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56078#discussion_r258455411
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit-terra/default.nix b/pkgs/development/python-modules/qiskit-terra/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    vcrpy
> +    jupyter
> +  ];
> +
> +  checkPhase = "QISKIT_TESTS=skip_online python -m unittest discover -s test";
> +
> +  meta = {
> +    description = "Terra provides the foundations for Qiskit. It allows the user to write quantum circuits easily, and takes care of the constraints of real hardware";

Too long. See https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes and https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes.
