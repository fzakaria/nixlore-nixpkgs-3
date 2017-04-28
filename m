From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add an errata section?
Date: Fri, 28 Apr 2017 20:37:03 +0000
Message-ID: <25300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25300
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sometimes we need to break the stable contract as with deprecating grsecurity or when a bug fix requires bumping packages beyond what is normally done (due to lack of manpower to backport just the fixes).  An entry in the changelog might not be too easy for users to discover, however, nor may they think to check the changelog for such things.

What about adding an "errata" with dated entries (or some other method of clearly letting the user know that they are affected), listing instances where changes have been made to a stable branch that requires user intervention of some sort or otherwise breaks the stable contract. We could then recommend checking the errata before `nixos-rebuild` &c.

Alternatively, we should at least establish a protocol for adding the appropriate information to an existing section in the manual (I'm pretty sure we break the stable contract quite often in pursuit of fixing security bugs, for example, without ever documenting it in a user-visible manner).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25300
