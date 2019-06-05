From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpssh: init at 1.3.3
Date: Wed, 05 Jun 2019 02:43:22 +0000
Message-ID: <62662.rc290564511@nixpkgs.nixlore.dev>
In-Reply-To: <62662.rc290434185@nixpkgs.nixlore.dev>
References: <62662@nixpkgs.nixlore.dev> <62662.rc290434185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62662#discussion_r290564511
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mpssh/default.nix b/pkgs/tools/networking/mpssh/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "mpssh";
> +  version = "1.3.3";
> +
> +  src = fetchFromGitHub {
> +    sha256 = "0iibzb9qrwf9wsmp2b8j76qw66ql8fw5jx02x82a22fsaznb5dng";
> +    rev = "${version}";
> +    repo = "mpssh";

@ktf @mmahut `repo = pname;` also valid.
