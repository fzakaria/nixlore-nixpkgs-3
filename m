From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roxterm: 3.3.2 -> 3.7.5
Date: Sat, 31 Aug 2019 03:35:18 +0000
Message-ID: <67807.rc319709886@nixpkgs.nixlore.dev>
In-Reply-To: <67807.patch.dfee5f09acaa@nixpkgs.nixlore.dev>
References: <67807@nixpkgs.nixlore.dev> <67807.patch.dfee5f09acaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67807#discussion_r319709886
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/roxterm/default.nix b/pkgs/applications/misc/roxterm/default.nix
> @@ -1,54 +1,38 @@
> [...]
> -let version = "3.3.2";
> -in stdenv.mkDerivation rec {
> -  name = "roxterm-${version}";
> +stdenv.mkDerivation rec {
> +  pname = "roxterm";
> +  version = "3.7.5";
>  
>    src = fetchurl {

since your using an archive from GitHub, you're better off replacing with fetchFromGitHub
