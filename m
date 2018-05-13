From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: meson could be bumped from 0.44.0 to 0.46.0
Date: Sun, 13 May 2018 03:02:41 +0000
Message-ID: <40422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40422
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

meson is on version 0.44.0 in nixpkgs. There already is a version 0.46.0.
Sadly there is a bug in meson 0.44.0 , which hinders me from packaging with it (the problem is with https://github.com/sardemff7/eventd, I have a workaround, but it's not nice). That bug is already fixed in meson 0.44.1. It would be nice if someone came around for a version bump.

Sadly that will probably trigger a lot of package rebuilding …

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40422
