From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcdf: 4.6.1 -> 4.7.3
Date: Fri, 20 Dec 2019 07:56:25 +0000
Message-ID: <76077.rc360260408@nixpkgs.nixlore.dev>
In-Reply-To: <76077.patch.9fff97e1711d@nixpkgs.nixlore.dev>
References: <76077@nixpkgs.nixlore.dev> <76077.patch.9fff97e1711d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76077#discussion_r360260408
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/netcdf/default.nix b/pkgs/development/libraries/netcdf/default.nix
> @@ -37,9 +38,12 @@ in stdenv.mkDerivation rec {
>        "--enable-netcdf-4"
>        "--enable-dap"
>        "--enable-shared"
> +      "--disable-dap-remote-tests"

why the disable ? maybe put an inline comment
