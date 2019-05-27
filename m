From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docear: init at 1.2.0
Date: Mon, 27 May 2019 00:40:46 +0000
Message-ID: <61817.rc287621688@nixpkgs.nixlore.dev>
In-Reply-To: <61817.patch.bd95c913b897@nixpkgs.nixlore.dev>
References: <61817@nixpkgs.nixlore.dev> <61817.patch.bd95c913b897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61817#discussion_r287621688
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/docear/default.nix b/pkgs/applications/office/docear/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +, oraclejre
> +, antialiasFont ? true
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "docear";
> +  version = "1.2";
> +  name = "${pname}-${version}";

This is actually already set so you can omit it.
