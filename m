From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] treewide: mass rebuild complicated cleanups
Date: Fri, 19 Oct 2018 18:53:47 +0000
Message-ID: <48721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48721
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Continuation of #47233.

The first two patches homogenize gcc expressions (i.e. make `diff` between them as small as possible) in the hope that they could be merged into a single expression eventually.

I have no idea whether the third patch does the right thing.

###### Things done

- [X] Running on top of this for two months without issues.

/cc @Ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/pull/48721
base-commit: c1272a966cd1d96505619bd71130d5a4eb3703ad
