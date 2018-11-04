From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update jupyter packages to python 3 only packages with 27 support
Date: Sun, 04 Nov 2018 07:26:37 +0000
Message-ID: <49721.rc230578212@nixpkgs.nixlore.dev>
In-Reply-To: <49721.patch.394d662fa843@nixpkgs.nixlore.dev>
References: <49721@nixpkgs.nixlore.dev> <49721.patch.394d662fa843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49721#discussion_r230578212
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipykernel/4.nix b/pkgs/development/python-modules/ipykernel/4.nix
> @@ -0,0 +1,42 @@
> [...]
> +  # I don't want to add all supported backends as propagatedBuildInputs
> +  doCheck = false;
> +
> +  meta = {
> +    description = "IPython Kernel for Jupyter";
> +    homepage = http://ipython.org/;
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ fridh ];

Can you remove me. I don't care about 2.7.
