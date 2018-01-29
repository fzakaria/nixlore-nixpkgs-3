From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RDY] init gpg python bindings + Alot: 0.5.1 -> 0.7.0
Date: Mon, 29 Jan 2018 15:46:54 +0000
Message-ID: <30429.rc164470544@nixpkgs.nixlore.dev>
In-Reply-To: <30429.patch.a8403b64f837@nixpkgs.nixlore.dev>
References: <30429@nixpkgs.nixlore.dev> <30429.patch.a8403b64f837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30429#discussion_r164470544
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gpgme/default.nix b/pkgs/development/libraries/gpgme/default.nix
> @@ -1,15 +1,21 @@
> [...]
> -    url = "mirror://gnupg/gpgme/${name}.tar.bz2";
> -    sha256 = "14q619lxbk64vz7lih5gjb928qm28jrnn1h3yhsrrff3jw8yv3qs";
> -  };
> +  src = /home/teto/gpgme;
> +  # src = fetchurl {
> +  #   url = "mirror://gnupg/gpgme/${name}.tar.bz2";
> +  #   sha256 = "14q619lxbk64vz7lih5gjb928qm28jrnn1h3yhsrrff3jw8yv3qs";
> +  # };

What's going on here?
