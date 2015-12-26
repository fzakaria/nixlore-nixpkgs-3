From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fail2ban:Enable jails by default
Date: Sat, 26 Dec 2015 15:54:29 +0000
Message-ID: <11958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11958
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...solving the mystery of why enabling fail2ban has no immediate effect.

We don't have a vast stable of disabled jails, so it probably makes sense to let people explicitly _disable_ them (that is, it) if they really want to. Principle of least astonishment.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11958
base-commit: d623916494772649d8868f496210605544024a17
