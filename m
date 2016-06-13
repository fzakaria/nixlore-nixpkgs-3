From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [texlive] Adding Gregorio
Date: Mon, 13 Jun 2016 19:22:46 +0000
Message-ID: <16215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16215
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I’d like to contribute a Nix expression for [Gregorio](http://gregorio-project.github.io/) — tools for beautifully typesetting Gregorian chant.

It needs to plug itself into a TeX Live installation.

I already have a working expression here — [`gregorio.nix` in michalrus/dotfiles@2183df5](https://github.com/michalrus/dotfiles/blob/2183df5384544d6e17f94da5fd44d41264b1c2b3/.nixos-config.symlink/pkgs/gregorio.nix) — but plugging into our `pkgs.texlive.combine` seems a bit… hacky (see the part in my [`notebook.nix`](https://github.com/michalrus/dotfiles/blob/2183df5384544d6e17f94da5fd44d41264b1c2b3/.nixos-config.symlink/notebook.nix#L94-L97) and the last lines of `gregorio.nix` above).

@vcunat, how should I improve that and _where_ should `gregorio.tex` be put inside the `<nixpkgs>` tree?
## Technical details
- System: 16.09pre84674.fbde3a7 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre84674.fbde3a7"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16215
