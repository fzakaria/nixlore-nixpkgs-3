From: "hkjn" <hkjn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add `python3Packages.ckcc-protocol` package, and list it as a dependency for `electrum`.
Date: Sun, 27 Oct 2019 17:10:50 +0000
Message-ID: <66516.rc339353556@nixpkgs.nixlore.dev>
In-Reply-To: <66516.rc339350381@nixpkgs.nixlore.dev>
References: <66516@nixpkgs.nixlore.dev> <66516.rc339350381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66516#discussion_r339353556
X-GitHub-Login: hkjn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ckcc-protocol/default.nix b/pkgs/development/python-modules/ckcc-protocol/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  disabled = ! pythonAtLeast "3.6";
> +
> +  propagatedBuildInputs = [ click ecdsa hidapi pyaes ];
> +
> +  meta = {
> +    description = "Communicate with your Coldcard using Python";
> +    homepage = https://github.com/Coldcard/ckcc-protocol;
> +    license = lib.licenses.gpl3;

Done.
