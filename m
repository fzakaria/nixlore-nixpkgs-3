From: "pandaman64" <pandaman64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python: qiskit: 0.6.1 -> 0.7.3
Date: Thu, 21 Feb 2019 05:05:57 +0000
Message-ID: <56078.rc258780979@nixpkgs.nixlore.dev>
In-Reply-To: <56078.rc258455107@nixpkgs.nixlore.dev>
References: <56078@nixpkgs.nixlore.dev> <56078.rc258455107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56078#discussion_r258780979
X-GitHub-Login: pandaman64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit-aer/default.nix b/pkgs/development/python-modules/qiskit-aer/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    numpy
> +  ];
> +
> +  checkInputs = [
> +    qiskit-terra
> +  ];
> +
> +  checkPhase = "python -m unittest discover -s test";

fixed
