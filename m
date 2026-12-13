From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bcachefs-tools: 1.39.7 -> 1.40.1
Date: Sun, 13 Dec 2026 15:57:18 +0000
Message-ID: <601905.rc4904919611@nixpkgs.nixlore.dev>
In-Reply-To: <601905.patch.6c1915dba7d3@nixpkgs.nixlore.dev>
References: <601905@nixpkgs.nixlore.dev> <601905.patch.6c1915dba7d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601905#discussion_r4904919611
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213155718.0SesA-moybdWNG65EtWV6W6WZBtdEk_Pve8e8WBl_YY@z>

> diff --git a/pkgs/by-name/bc/bcachefs-tools/package.nix b/pkgs/by-name/bc/bcachefs-tools/package.nix
> @@ -86,39 +56,29 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>    enableParallelBuilding = true;
>  
> -  installFlags = [
> -    "install"
> -    "install_dkms"
> -  ];
> -

`install` already implies `install_dkms`.
