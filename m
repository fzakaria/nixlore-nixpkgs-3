From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.coq-bits: init at 20190812
Date: Wed, 23 Oct 2019 15:47:28 +0000
Message-ID: <71704.rc338130834@nixpkgs.nixlore.dev>
In-Reply-To: <71704.patch.c9616d97e3f5@nixpkgs.nixlore.dev>
References: <71704@nixpkgs.nixlore.dev> <71704.patch.c9616d97e3f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71704#discussion_r338130834
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/coq-bits/default.nix b/pkgs/development/coq-modules/coq-bits/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    owner = "coq-community";
> +    repo = "coq-bits";
> +    rev = "f74498a6c67e97d9565e139d62be8eaae7111f06";
> +    sha256 = "1ibg37qxgkmpbpvc78qcb179bcnzl149z1kzwdm8n98xk5ibavrf";
> +  };
> +
> +  buildInputs = [ coq ];
> +  propagatedBuildInputs = [ mathcomp ssreflect ];

```suggestion
  propagatedBuildInputs = [ mathcomp-algebra ];
```
