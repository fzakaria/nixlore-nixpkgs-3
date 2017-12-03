From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-prezto: updating "4f19700" -> "221c6cd"
Date: Sun, 03 Dec 2017 13:43:37 +0000
Message-ID: <32004.rc154524332@nixpkgs.nixlore.dev>
In-Reply-To: <32004.rc153043014@nixpkgs.nixlore.dev>
References: <32004@nixpkgs.nixlore.dev> <32004.rc153043014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32004#discussion_r154524332
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh-prezto/default.nix b/pkgs/shells/zsh-prezto/default.nix
> @@ -1,28 +1,14 @@
> [...]
> -    rev = "9b7d216ec095ccee541ebfa5f04249aa2964d054";
> -    sha256 = "1pvmfcqdvdi3nc1jm72f54mwf06yrmlq31pqw6b5fczawcz02jrz";
> -  };
> -in stdenv.mkDerivation rec {
> -  rev = "4f19700919c8ebbaf75755fc0d03716d13183f49";
> +stdenv.mkDerivation rec {
> +  rev = "221c6cd1283654ba77db052ee27aef613395321c";
>    name = "zsh-prezto-2015-03-03_rev${builtins.substring 0 7 rev}";

tnx, makes sense, i'll fix it
