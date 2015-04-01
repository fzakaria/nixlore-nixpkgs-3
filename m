From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?It=E2=80=99s_easy_to_miss_that_nix-channel_has_different_contex?= =?utf-8?q?ts?=
Date: Wed, 01 Apr 2015 00:55:16 +0000
Message-ID: <7113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7113
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It took me a few hours of head scratching to find out, that nix-channel needs to be called as root to change the system channel. In hindsight that’s obvious, but it seems easy to miss.

I’m aware that this is a nix thing, but it mostly is of concern to NixOS I guess.

How about a message “switched to / added channel foo for user bar”? Since it’s an instant command I think it makes sense to break the rule of silence for that.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7113
