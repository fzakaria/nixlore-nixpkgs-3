From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/shells: Avoid overriding the environment for other child shells
Date: Thu, 30 Aug 2018 13:22:55 +0000
Message-ID: <45784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45784
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

An edited version of #44720.

###### Things done

- [X] It boots.
- [X] bash and zsh in tty, pty and over ssh work.
- [X] Checked fish.

/cc @lnl7 @pxc @rnhmjoj from git-blame

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45784
base-commit: 523a7c879fcc10de84ebc917a2e1915efc25375d
