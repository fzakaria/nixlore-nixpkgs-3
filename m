From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Criterion package
Date: Sat, 11 Aug 2018 18:26:49 +0000
Message-ID: <44911.rc209434169@nixpkgs.nixlore.dev>
In-Reply-To: <44911.patch.2fa8d0363047@nixpkgs.nixlore.dev>
References: <44911@nixpkgs.nixlore.dev> <44911.patch.2fa8d0363047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44911#discussion_r209434169
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boxfort/default.nix b/pkgs/development/libraries/boxfort/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +stdenv.mkDerivation {
> +  name = "boxfort-0.0.1";
> +  src = fetchFromGitHub {
> +    owner = "diacritic";
> +    repo = "BoxFort";
> +    rev = "4bac60bf13a49eadb76f55343164cbe8199b8d66";
> +    sha256 = "1y3iywqhplffrmmydplkc9641ndyp7x8wq9h7ap5083s6ff5nk1g";
> +    fetchSubmodules = true;

Is it really necessary ? I haven't seen any submodule on github.
