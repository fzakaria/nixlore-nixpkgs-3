From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] xSDK initialize libraries for the exascale computing project
Date: Tue, 16 Apr 2019 17:08:31 +0000
Message-ID: <59714.rc275902674@nixpkgs.nixlore.dev>
In-Reply-To: <59714.patch.6ed670d7711c@nixpkgs.nixlore.dev>
References: <59714@nixpkgs.nixlore.dev> <59714.patch.6ed670d7711c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59714#discussion_r275902674
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/dealii/default.nix b/pkgs/development/libraries/science/math/dealii/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  buildInputs = [ cmake mpi ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/dealii/dealii;
> +    description = "Computational solution of partial differential equations using adaptive finite elements";
> +    license = licenses.lgpl3;

```suggestion
    license = licenses.lgpl21Plus;
```
