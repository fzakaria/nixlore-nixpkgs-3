From: "maxkrieger" <maxkrieger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LaTeX cards in Anki render blank
Date: Sun, 07 Apr 2019 03:26:26 +0000
Message-ID: <59091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59091
X-GitHub-Login: maxkrieger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
LaTeX cards in Anki render as empty 1x1 images. Using `nixpkgs.anki` and `nixpkgs.texlive.combined.scheme-full` (though the `nixos` channel versions have the same issue).

### Steps to reproduce

* Install `nixpkgs.texlive.combined.scheme-full`

* Install `nixpkgs.anki`

* Make a card with LaTeX content e,g `[latex]Hello[/latex]`.

* Observe the rendered card does not render the LaTeX

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.107, NixOS, 18.09.2367.15f08994517 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(max): `"nixpkgs-19.09pre173147.03050e9749e"`
 - channels(root): `"nixos-hardware, nixos-18.09.2367.15f08994517, unstable-19.03pre166740.422b6bd489a"`
 - nixpkgs: `/home/max/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59091
