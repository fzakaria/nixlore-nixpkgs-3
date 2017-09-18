From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: erlang without X dependencies
Date: Mon, 18 Sep 2017 05:23:01 +0000
Message-ID: <29518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29518
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

We are already building a lot of variations of erlang (different versions, different bits compiled in). Would it be acceptable to add yet another one - without X dependencies? 

My guess is that most people don't actually need the X deps, so we could probably remove the X deps from the base version and then have a separate derivation with X support.

Cc:  @the-kenny @sjmackenzie @couchemar @gleber

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29518
