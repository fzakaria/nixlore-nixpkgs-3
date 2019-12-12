From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Add `pkgs.lib.encodeGNUCommandLine`
Date: Thu, 12 Dec 2019 00:32:21 +0000
Message-ID: <75539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75539
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This adds a new utility to intelligently convert Nix records to
command line options to reduce boilerplate for simple use cases and to
also reduce the likelihood of malformed command lines

###### Things done

I ran `nix-instantiate --eval --strict lib/tests/misc.nix`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75539
base-commit: a8d70a07dfb90c4462f5d64af660189c70787eb7
