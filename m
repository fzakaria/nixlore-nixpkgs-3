From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update: Zeronet, Init: pythonPackages: merkletools
Date: Mon, 09 Sep 2019 21:46:22 +0000
Message-ID: <68231.rc322469537@nixpkgs.nixlore.dev>
In-Reply-To: <68231.rc322335934@nixpkgs.nixlore.dev>
References: <68231@nixpkgs.nixlore.dev> <68231.rc322335934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68231#discussion_r322469537
X-GitHub-Login: ghost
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

IIRC, there's a mixture of quoted and unquoted homepage links all over nixpkgs.
Perhaps we need a mass PR to change all of these to whatever the correct usage is?
