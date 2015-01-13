From: "maxigit" <maxigit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tig doesn't depend on git
Date: Tue, 13 Jan 2015 13:39:10 +0000
Message-ID: <5741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5741
X-GitHub-Login: maxigit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm new to nixos and I tried to install `tig` (a `git` CLI). Surprisingly, installing `tig` doesn't install `git`.
I know technically, you don't need to `git` to build `tig`, but you can't run `tig` without `git`. Moreover some version of `tig` might expect some version of `git` to work.
So one can say that there is a "soft runtime dependency" between the to software.

So my question is, is the fact that there is no dependency between `tig` and `git` and mistake or a design choice ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5741
