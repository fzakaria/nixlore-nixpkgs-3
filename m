From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Emacs package updates
Date: Mon, 23 Jul 2018 12:30:34 +0000
Message-ID: <44007.rc204382565@nixpkgs.nixlore.dev>
In-Reply-To: <44007.patch.095e2f961f8d@nixpkgs.nixlore.dev>
References: <44007@nixpkgs.nixlore.dev> <44007.patch.095e2f961f8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44007#discussion_r204382565
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs-modes/elpa-packages.nix b/pkgs/applications/editors/emacs-modes/elpa-packages.nix
> @@ -25,7 +25,7 @@ self:
>      super = removeAttrs imported [ "dash" ];
>  
>      elpaBuild = import ../../../build-support/emacs/elpa.nix {
> -      inherit fetchurl lib stdenv texinfo;

This is fixed in master, by @adisbladis: https://github.com/NixOS/nixpkgs/pull/43998#issuecomment-406969066
