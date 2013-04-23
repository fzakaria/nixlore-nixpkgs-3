From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Python-gobject update to 3.0.4, for bluez-simple-agent to work
Date: Tue, 23 Apr 2013 19:45:25 +0000
Message-ID: <486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes 'bluez' python programs work (they import gi.repository, iirc), like bluez-simple-agent. But I don't know if it breaks things.

bluez-simple-agent is what I use to authenticate bluetooth devices, so for me it is important to have it working.

It'd be nice if some python maintainer could take a look; if it breaks things, we can have two pygobject.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/486
base-commit: d44ffc533826532f1d874d7cba55a204598927c1
