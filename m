From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.qiskit: 0.14.0 -> 0.17.0
Date: Wed, 29 Jan 2020 16:51:24 +0000
Message-ID: <78772.rc372504113@nixpkgs.nixlore.dev>
In-Reply-To: <78772.patch.df0533590112@nixpkgs.nixlore.dev>
References: <78772@nixpkgs.nixlore.dev> <78772.patch.df0533590112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78772#discussion_r372504113
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit/default.nix b/pkgs/development/python-modules/qiskit/default.nix
> @@ -1,65 +1,51 @@
> [...]
> +    qiskit-aer
> +    qiskit-ignis
> +    qiskit-ibmq-provider
>    ];
>  
> -  # Pypi's tarball doesn't contain tests
> -  doCheck = false;
> +  doCheck = true;

```suggestion
```
