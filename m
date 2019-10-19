From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update FPGA tools
Date: Sat, 19 Oct 2019 17:23:25 +0000
Message-ID: <71238.rc336746117@nixpkgs.nixlore.dev>
In-Reply-To: <71238.patch.366321b6e889@nixpkgs.nixlore.dev>
References: <71238@nixpkgs.nixlore.dev> <71238.patch.366321b6e889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71238#discussion_r336746117
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nmigen/default.nix b/pkgs/development/python-modules/nmigen/default.nix
> @@ -38,25 +33,7 @@ buildPythonPackage rec {
> [...]
> -      tool nextpnr "nextpnr-ecp5" //
> -      tool icestorm "icepack" //
> -      tool trellis "ecppack";
> -  in ''
> -    substituteInPlace nmigen/_toolchain.py \
> -      --replace 'overrides = {}' \
> -                'overrides = ${builtins.toJSON toolchainOverrides}'
> -  '';

❤️
