From: "doshitan" <doshitan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell-twilio: disable test suite
Date: Sat, 07 May 2016 16:06:20 +0000
Message-ID: <15291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15291
X-GitHub-Login: doshitan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It requires some environment variables to be set in order to run against
a Twilio account. Not something we want to do I don't think.

@peti not sure if the correct place for this kind of thing is here or in cabal2nix.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15291
base-commit: 0a9b7b31591b8108dc9f91901bc68ef8758359a0
