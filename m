From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.qiskit: 0.14.0 -> 0.17.0
Date: Wed, 29 Jan 2020 16:35:39 +0000
Message-ID: <78772.rc372494745@nixpkgs.nixlore.dev>
In-Reply-To: <78772.r350238184@nixpkgs.nixlore.dev>
References: <78772@nixpkgs.nixlore.dev> <78772.r350238184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78772#discussion_r372494745
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/marshmallow-polyfield/default.nix b/pkgs/development/python-modules/marshmallow-polyfield/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    sha256 = "963a01e80bca5cb4da42b8d2f7e6e90946257ae22d22ff2ed104a8a863eeb0c6";
> +  };
> +
> +  propagatedBuildInputs = [
> +    marshmallow
> +  ];
> +
> +  doCheck = true;

default

```suggestion
```
