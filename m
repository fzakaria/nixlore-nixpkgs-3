From: "Havvy" <Havvy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove `nightly` `iojs` builds.
Date: Thu, 09 Apr 2015 15:54:15 +0000
Message-ID: <7293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7293
X-GitHub-Login: Havvy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `iojs` package (`nixpkgs.iojs`) has an option to build nightly or not.

Given that the package is only updated every once in a while, it's not truly building tonight's nightly but a random nightly that isn't going to be useful to anybody.

It also complicates the structure of the derivative for what I perceive to be no gain.

As such, I'd like to clean up the derivation and remove the nightly stuff. Any objections?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7293
