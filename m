From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] An importable modulesPath, once again
Date: Sat, 06 Jun 2015 22:42:12 +0000
Message-ID: <8204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8204
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the simplest way I can think of to make it happen and work the way it used to (which doesn't seem that bad). Alternative to #8189 and should resolve #8188.

This feels like an extremely noisy problem that has a dozen valid solutions. @edolstra @shlevy @nbp probably care the most. I'm building my functionality on top of this but will swap out something else if people prefer it. I mostly just want to put this problem behind us and move on :smile:

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8204
base-commit: 09b95b88a5e4c59d17f44da4c5418bbf2bebddf2
