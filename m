From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: allow services.mingetty.autologinUser to only work on certain ttys
Date: Mon, 02 Mar 2020 19:43:41 +0000
Message-ID: <81552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81552
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When `services.mingetty.autologinUser` is set to a username, all the ttys will be automatically logged in as that user.

It would be nice if it was possible to select which tty this should work on (e.g. only tty1).

CC @dezgeg (initial contributor of feature #7372)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81552
