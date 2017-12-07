From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] nixos: doc: implement related packages in the manual
Date: Thu, 07 Dec 2017 21:47:24 +0000
Message-ID: <32424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32424
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
A rebase and a partial rewrite of #14860 which I can't reopen for some reason that implements #9306 (finally!).

This version doesn't define any new types or `mkOption`s. It's super-uber-simple.

It does this
![screenshot](http://i.imgur.com/VrAxxsI.png)
(that's an old screenshot from #14860, this version looks a tiny bit different, but I'm too lazy to make a new one, its close enough)
when you write f56b5824ad06cd03ebd1d1b9cf11a8db30dccb09.

Adding `relatedPackages` to options puts a pressure on package maintainers to maintain good package descriptions or else the manual would look very ugly. Its a good thing.

###### Things done

- [X] Manual builds.
- [X] Trivial nixos `configure.nix` builds.
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32424
base-commit: e91f5f91447be9d5132abda11aed69f70a02bd10
