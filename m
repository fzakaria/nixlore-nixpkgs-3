From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python: qiskit: 0.6.1 -> 0.7.3
Date: Wed, 20 Feb 2019 12:15:54 +0000
Message-ID: <56078.rc258454707@nixpkgs.nixlore.dev>
In-Reply-To: <56078.patch.a01e91f0438c@nixpkgs.nixlore.dev>
References: <56078@nixpkgs.nixlore.dev> <56078.patch.a01e91f0438c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56078#discussion_r258454707
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit-aer/default.nix b/pkgs/development/python-modules/qiskit-aer/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  checkInputs = [
> +    qiskit-terra
> +  ];
> +
> +  checkPhase = "python -m unittest discover -s test";
> +
> +  meta = {
> +    description = "Aer is a high performance simulator for quantum circuits that includes noise models";

```suggestion
    description = "A high performance simulator for quantum circuits that includes noise models";
```
