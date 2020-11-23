From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add Emacs packages: apheleia, isearch-prop, isearch-plus
Date: Mon, 23 Nov 2020 12:54:31 +0000
Message-ID: <81061.rc528682354@nixpkgs.nixlore.dev>
In-Reply-To: <81061.r536444676@nixpkgs.nixlore.dev>
References: <81061@nixpkgs.nixlore.dev> <81061.r536444676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81061#discussion_r528682354
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs-modes/evil-numbers-janpath/default.nix b/pkgs/applications/editors/emacs-modes/evil-numbers-janpath/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  installPhase = ''
> +    install -d $out/share/emacs/site-lisp
> +    install *.el *.elc $out/share/emacs/site-lisp
> +  '';
> +
> +  meta = {
> +    description = "Increment and decrement numbers as in Vim";
> +    homepage = https://github.com/janpath/evil-numbers;

```suggestion
    homepage = "https://github.com/janpath/evil-numbers";
```
