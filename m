From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gitAndTools.git-dit: Remove me as maintainer
Date: Sun, 24 Sep 2017 11:40:27 +0000
Message-ID: <29735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29735
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because the main developer (I'm co-author) of git-dit refuses to add a `Cargo.lock` file to the repository and follow some basic ways to ensure packaging is easy, I refuse to maintain the package any longer.

We have git-dit in version 0.1.0. Current version is 0.4.0, but we cannot package it because `Cargo.lock` missing. I refuse to break my head for packaging this.

---

I submitted this as patch to the other maintainers of the package before so they can apply this to their tree for eventual merge... but as this hasn't happened yet, I submit it here.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29735
base-commit: f069ee7af68ecb6aea4ac9c3cdbd234e714b726e
