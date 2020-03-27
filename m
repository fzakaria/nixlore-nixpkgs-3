From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.qiskit-ignis: init at 0.2.0
Date: Fri, 27 Mar 2020 21:38:10 +0000
Message-ID: <83306.rc399550064@nixpkgs.nixlore.dev>
In-Reply-To: <83306.rc399537871@nixpkgs.nixlore.dev>
References: <83306@nixpkgs.nixlore.dev> <83306.rc399537871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83306#discussion_r399550064
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit-ignis/default.nix b/pkgs/development/python-modules/qiskit-ignis/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    numpy
> +    qiskit-terra
> +    scipy
> +  ];
> +
> +  # Tests
> +  pythonImportsCheck = [ "qiskit.ignis" ];
> +  dontUseSetuptoolsCheck = true;

Odd. Didn't happen on mine. NBD. Fix in progress.
