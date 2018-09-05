From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] texinfo: fix for the new perl
Date: Wed, 05 Sep 2018 00:43:08 +0000
Message-ID: <46075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46075
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Two `perl` versions are a bit too much.

###### Things done

- [X] It builds and passes its own tests.
- [X] Saves a bunch of space.

<strike>I think this should be stable enough for staging-next.</strike> Added a hack to prevent mass-rebuild, rebased onto master.

/cc @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46075
base-commit: a9a380b259df806bb351a2c4a013ed7858813988
