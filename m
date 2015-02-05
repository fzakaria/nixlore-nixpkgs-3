From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Port over Haskell fixes relating to Darwin to NG
Date: Thu, 05 Feb 2015 00:21:10 +0000
Message-ID: <6162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6162
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti These are fixes I've copied over from the old `haskell-packages.nix` framework.  There is nothing here that should be different from what we were doing before, except that I conditionalized the `fsnotify` tests so that they are only disabled on Darwin (before they were always disabled).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6162
base-commit: 1dd23a28cb4179551337421bb177f0c96aa54a11
