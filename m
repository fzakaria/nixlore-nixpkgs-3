From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wishbone-tool: init at 0.2.8
Date: Thu, 22 Aug 2019 07:44:29 +0000
Message-ID: <67220.rc316537515@nixpkgs.nixlore.dev>
In-Reply-To: <67220.patch.e9ccd6fa3d89@nixpkgs.nixlore.dev>
References: <67220@nixpkgs.nixlore.dev> <67220.patch.e9ccd6fa3d89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67220#discussion_r316537515
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/wishbone-tool/default.nix b/pkgs/development/tools/misc/wishbone-tool/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, fetchFromGitHub, rustPlatform, libusb }:
> +let
> +  version = "0.2.8";
> +  src = fetchFromGitHub {
> +    owner = "xobs";
> +    repo = "wishbone-utils";
> +    rev = "v${version}";
> +    sha256 = "1ck3y55x3zn5qm4m65m678p0z800cjscmn9dvpadzk13d22vvjrj";

Looks like there's a hash mismatch here, I get `0v6s5yl0y6bd2snf12x6c77rwvqkg6ybi1sm4wr7qdgbwq563nxp`
