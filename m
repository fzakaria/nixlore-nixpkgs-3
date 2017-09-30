From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Arrow keys don't work in konsole, yakuake
Date: Sat, 30 Sep 2017 12:14:25 +0000
Message-ID: <29951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29951
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The arrow keys, and also Home, End etc. don't work in konsole or yakuake.

Pressing them does nothing - in particular it does *not* print an escape code, which makes me think that this isn't a `TERMINFO` problem.

I *am* using these from XFCE, rather than KDE, but I would hope that that would be supported.

### Steps to reproduce

Install konsole. Try to use the arrow keys.

## Technical details

* System: 18.03pre116572.9824ca6975 (Impala)
* Nix version: 1.11.15
* Nixpkgs version: 18.03pre116572.9824ca6975
* Sandboxing enabled: yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29951
