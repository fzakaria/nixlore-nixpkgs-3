From: "chessai" <chessai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clfft: init at 2.12.2
Date: Mon, 21 Oct 2019 07:10:32 +0000
Message-ID: <71494.rc336863741@nixpkgs.nixlore.dev>
In-Reply-To: <71494.rc336863077@nixpkgs.nixlore.dev>
References: <71494@nixpkgs.nixlore.dev> <71494.rc336863077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71494#discussion_r336863741
X-GitHub-Login: chessai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/clfft/default.nix b/pkgs/development/libraries/clfft/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +in stdenv.mkDerivation {
> +  pname = "clfft";
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "clMathLibraries";
> +    repo = "clFFT";
> +    rev = "ce107c4d5432d70321af8980a5e7fb64c4b4cce4";

okay. this is the commit from that version, but i can surely see why that's preferable. fixing.
