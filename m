From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ncurses apps get displayed incorrectly
Date: Thu, 14 Sep 2017 07:40:25 +0000
Message-ID: <29355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29355
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Since my latest update, unstable: 01c3847b9c -> 1b1fc65505 curses apps get displayed incorrectly. This affects `mutt`, `bmon`, `ranger` but (strangely) not `tig`.

I could provide screenshots if required.

### Steps to reproduce

I don't know. Maybe it is enough to use these apps on 1b1fc65505

## Technical details

* System: 18.03pre115166.1b1fc65505 (Impala)
* Nix version: nix-env (Nix) 1.11.14
* Nixpkgs version: "18.03pre115166.1b1fc65505"
* Sandboxing enabled: build-use-sandbox = true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29355
