From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tmux: wrapped program to set TERMINFO variable
Date: Tue, 30 Sep 2014 17:04:18 +0000
Message-ID: <4335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4335
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my non-NixOS system, tmux is unable to find the terminfo in `~/.nix-profile/share/terminfo`.
I'm not sure this is the right way to solve this problem, but using `makeWrapper` works.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4335
base-commit: f96684c71a4f37f14e7f68787a96a2c885ea673d
