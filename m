From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Sun, 05 Jul 2026 12:59:42 +0000
Message-ID: <513841.rc3524936295@nixpkgs.nixlore.dev>
In-Reply-To: <513841.rc3262400296@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev> <513841.rc3262400296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#discussion_r3524936295
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260705125942.gJ9PXlmBv1ZN2Gz8PHLKdsq0HzgBkGr9_Oxazl0w62I@z>

> diff --git a/pkgs/by-name/xr/xrt/xdna.nix b/pkgs/by-name/xr/xrt/xdna.nix
> @@ -0,0 +1,134 @@
> [...]
> +    plugin = xrt-amdxdna-plugin;
> +  };
> +
> +  meta = {
> +    description = "Xilinx Runtime with AMD XDNA NPU support for Ryzen AI";
> +    homepage = "https://github.com/amd/xdna-driver";
> +    license = lib.licenses.asl20;
> +    maintainers = [ ];

Please add yourself as a maintainer to the packages you add.
