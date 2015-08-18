From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: suspend does not trigger, despite desktopManagerHandlesLidAndPower = false
Date: Tue, 18 Aug 2015 00:35:29 +0000
Message-ID: <9313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9313
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed recently that this option has mostly stopped working for me. Occasionally closing the laptop lid will prompt a suspend (as it should), but most of the time, it appears to be entirely ignored. Prior to maybe this week (not sure of the exact time), it always worked.

I am running slim and i3, and have reproed this with linux 4.0 and 4.1

I am on commit 6a99539d72c760ecdc641e5c18c83ff38138b452 of nixpkgs

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9313
