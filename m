From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gitit: Remove staticDir and templatesDir
Date: Sun, 20 Sep 2015 16:39:51 +0000
Message-ID: <9962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9962
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as these cannot be overridden if specified here.

---

My attempt to fix #9863. I don't know whether this is a step in the right direction or not.

Ping to all haskellers I can find, because I have no clue who is responsible for the service file
**CC**: @gebner @gridaphobe @jb55 @khumba @psibi @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9962
base-commit: f5deff5137f8807cd9a0364bf3580c2853951126
