From: "thedavidmeister" <thedavidmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: can't build clippy for rust development
Date: Thu, 27 Jun 2019 11:19:46 +0000
Message-ID: <63852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63852
X-GitHub-Login: thedavidmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

want to be able to build clippy so that it is available in nix-shell

currently i have cargo in the nix shell by using the mozilla overlay

### Steps to reproduce

i tried following the steps here: https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md

i forked the clippy repo to be able to build a Cargo.lock but natively nix can't build using a specific nightly or configure rust flags (or can it with the overlay?)

i tried carnix over the same Cargo.lock but it only prefetched everything then spat out an empty `Cargo.nix` file

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63852
