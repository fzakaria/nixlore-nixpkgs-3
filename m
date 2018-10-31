From: "sephalon" <sephalon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fstrcmp: init at 0.7
Date: Wed, 31 Oct 2018 06:48:11 +0000
Message-ID: <49330.rc229579069@nixpkgs.nixlore.dev>
In-Reply-To: <49330.rc229242359@nixpkgs.nixlore.dev>
References: <49330@nixpkgs.nixlore.dev> <49330.rc229242359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49330#discussion_r229579069
X-GitHub-Login: sephalon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fstrcmp/default.nix b/pkgs/development/libraries/fstrcmp/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchzip {
> +    url = "https://sourceforge.net/projects/fstrcmp/files/fstrcmp/${version}/fstrcmp-${version}.D001.tar.gz";
> +    sha256 = "0yg3y3k0wz50gmhgigfi2dx725w1gc8snb95ih7vpcnj6kabgz9a";
> +  };
> +
> +  outputs = [ "out" "dev" "doc" "man" "devman" ];
> +
> +  buildInputs = [ libtool ghostscript groff ];

Correct, fixed.
