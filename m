From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/knot: allow full configuration by nix values
Date: Sun, 08 Oct 2023 08:18:42 +0000
Message-ID: <81460.rc1349650073@nixpkgs.nixlore.dev>
In-Reply-To: <81460.rc1340214863@nixpkgs.nixlore.dev>
References: <81460@nixpkgs.nixlore.dev> <81460.rc1340214863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81460#discussion_r1349650073
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -97,6 +97,8 @@
>  
>  - `pass` now does not contain `password-store.el`.  Users should get `password-store.el` from Emacs lisp package set `emacs.pkgs.password-store`.
>  
> +- `services.knot` now supports `.settings` from RFC42.  The change is not 100% compatible with the previous `.extraConfig`.

The error should be gone after merging PR https://github.com/NixOS/nixpkgs/pull/258361
