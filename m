From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update: Zeronet, Init: pythonPackages: merkletools
Date: Tue, 10 Sep 2019 06:23:54 +0000
Message-ID: <68231.rc322569377@nixpkgs.nixlore.dev>
In-Reply-To: <68231.rc322335934@nixpkgs.nixlore.dev>
References: <68231@nixpkgs.nixlore.dev> <68231.rc322335934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68231#discussion_r322569377
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/merkletools/default.nix b/pkgs/development/python-modules/merkletools/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +    sha256 = "0pdik5sil0xcrwdcgdfy86c5qcfrz24r0gfc8m8bxa0i7h7x2v9l";
> +  };
> +
> +  propagatedBuildInputs = [ pysha3 ];
> +
> +  meta = with lib; {
> +    description = "Python tools for creating Merkle trees, generating Merkle proofs, and verification of Merkle proofs";
> +    homepage = https://github.com/Tierion/pymerkletools;

Well, yeah, NixOs/rfcs#45 is not merged yet so the decision is not officially made yet, but I thought the consensus was to at least not to use unquoted URLs in new packages
