From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kmod-debian-aliases: init at 21-1
Date: Sat, 05 Sep 2015 23:24:07 +0000
Message-ID: <9669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9669
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a continuation of #3180; as said in the comments there, the rules need to be applied in stage 1 (and they weren't; but the message shows up randomly so I didn't notice it until now).

This also uses Debian's configuration file, instead of a hand-written one. The needed file also shows up in Ubuntu's package, but that is an old version due to https://github.com/NixOS/nixpkgs/commit/9f7d7adb052ceed89d817b46facbe7c192e36ce0.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9669
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
