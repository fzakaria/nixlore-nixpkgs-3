From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jacket: init at 0.46.1
Date: Thu, 03 Dec 2026 20:54:34 +0000
Message-ID: <596871.rc4791354189@nixpkgs.nixlore.dev>
In-Reply-To: <596871.patch.1673f8f27889@nixpkgs.nixlore.dev>
References: <596871@nixpkgs.nixlore.dev> <596871.patch.1673f8f27889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596871#discussion_r4791354189
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203205434.MbL_QN26feGoJn6MaFBIJHWC794oeyC3-5PpwbUHBDU@z>

> diff --git a/pkgs/by-name/ja/jacket/package.nix b/pkgs/by-name/ja/jacket/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +
> +  env = {
> +    LLVM_SYS_231_PREFIX = "${llvmPackages_23.llvm.dev}";
> +    LLVM_PREFIX = "${llvmPackages_23.llvm.dev}";
> +  };
> +
> +  doCheck = false;
> +  auditable = false;

A comment as to why we disable this might be good here.
