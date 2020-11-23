From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add Emacs packages: apheleia, isearch-prop, isearch-plus
Date: Mon, 23 Nov 2020 12:54:39 +0000
Message-ID: <81061.rc528682459@nixpkgs.nixlore.dev>
In-Reply-To: <81061.r536444676@nixpkgs.nixlore.dev>
References: <81061@nixpkgs.nixlore.dev> <81061.r536444676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81061#discussion_r528682459
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs-modes/git-undo/default.nix b/pkgs/applications/editors/emacs-modes/git-undo/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  installPhase = ''
> +    install -d $out/share/emacs/site-lisp
> +    install *.el *.elc $out/share/emacs/site-lisp
> +  '';
> +
> +  meta = {
> +    description = "Revert region to most recent Git-historical version";
> +    homepage = https://github.com/jwiegley/git-undo-el;

```suggestion
    homepage = "https://github.com/jwiegley/git-undo-el";
```
