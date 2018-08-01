From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] package GNOME Builder
Date: Wed, 01 Aug 2018 04:45:39 +0000
Message-ID: <44217.c409447906@nixpkgs.nixlore.dev>
In-Reply-To: <44217@nixpkgs.nixlore.dev>
References: <44217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44217#issuecomment-409447906
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried running it with `nix-shell -p gnome-builder autoconf clang clang-tools cmake ctags flatpak-builder gnome3.gjs gnumake indent meson packagekit pkgconfig python3 python3.pkgs.jedi python3.pkgs.lxml python3.pkgs.sphinx python3.pkgs.sphinx_rtd_theme rustup unzip which --run gnome-builder` and it works, except for getting `jedi not found, python auto-completion not possible.`

Also, since we have decided to use it with `nix-shell`/`direnv`, comment explaining why it does not work from the get-go and redirecting users to one of these solutions should be added to the top of the file.
