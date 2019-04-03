From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nahid-fonts:init at v0.3.0
Date: Wed, 03 Apr 2019 14:40:03 +0000
Message-ID: <58488.rc271776708@nixpkgs.nixlore.dev>
In-Reply-To: <58488.rc270607479@nixpkgs.nixlore.dev>
References: <58488@nixpkgs.nixlore.dev> <58488.rc270607479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58488#discussion_r271776708
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nahid-fonts/default.nix b/pkgs/data/fonts/nahid-fonts/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "nahid-fonts";
> +  version = "0.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "rastikerdar";
> +    repo = "nahid-font";
> +    rev = "v${version}";

`pname` is
`"nahid-fonts"`
but `repo` is
`"nahid-font"`
