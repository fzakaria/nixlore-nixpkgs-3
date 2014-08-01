From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Default RestartSec for xserver
Date: Fri, 01 Aug 2014 10:56:46 +0000
Message-ID: <3426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3426
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...it's 200ms, I'm playing with gdm and I don't have the time to change to a tty for debugging, because X keeps crashing and it keeps restarting.
Either we increase that to something like 10s, or make it overridable. The problem is that RestartSec is not a nixos option, perhaps mkDefault doesn't work.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3426
