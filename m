From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Phase out/deprecate polipo caching proxy from nixpkgs and nixos
Date: Wed, 10 Jan 2018 17:24:27 +0000
Message-ID: <33709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33709
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The [polipo caching proxy](https://www.irif.fr/~jch//software/polipo/) has been declared as unmaintained by its author in November 2016 [1].

As such, anyone using it may be exposed to security vulnerabilities.

Would it be possible to deprecate and then phase it out from both nixos[2] and nixpkgs[3]? I'd be happy to help if someone can give me some guidance.

Cc: @phreedom, @ehmry (polipo package maintainers) and @edolstra (polipo nixos config author)

References:

[1] https://github.com/jech/polipo/commit/4d42ca1b5849518762d110f34b6ce2e03d6df9ec
[2] https://github.com/NixOS/nixpkgs/blob/release-17.09/nixos/modules/services/networking/polipo.nix
[3] https://github.com/NixOS/nixpkgs/blob/56904d7c423f2b13b37fbd29f39bbb4b52bc7824/pkgs/servers/polipo/default.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33709
