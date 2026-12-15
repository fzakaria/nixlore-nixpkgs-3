From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Tue, 15 Dec 2026 16:52:31 +0000
Message-ID: <513841.rc4933249434@nixpkgs.nixlore.dev>
In-Reply-To: <513841.rc3262394415@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev> <513841.rc3262394415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#discussion_r4933249434
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrt/package.nix b/pkgs/by-name/xr/xrt/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +    xdna = callPackage ./xdna.nix { xrt = finalAttrs.finalPackage; };
> +  };
> +
> +  meta = {
> +    description = "Xilinx Runtime for FPGA/ACAP devices";
> +    homepage = "https://github.com/Xilinx/XRT";
> +    license = lib.licenses.asl20;
> +    maintainers = [ ];

Added myself to maintainers.
