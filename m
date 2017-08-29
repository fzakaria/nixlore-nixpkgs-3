From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support progress reporting in default stdenv builder
Date: Tue, 29 Aug 2017 23:12:24 +0000
Message-ID: <28720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28720
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of Nix 1.12, we have preliminary progress reporting support. It would be great to experiment with sandwiching that into our default `stdenv` builder (the one that calls `configure/make/make install`). This would cause a mass rebuild but would be a good step towards reducing build noise and improving user friendliness.

We'll obviously want to do this for all sorts of language-specific builders too, but for now I'd start with the basic one.

cc @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28720
