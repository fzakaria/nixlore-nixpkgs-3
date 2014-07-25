From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qt-5.3: added attrPath="qt53Full" and "attrPath="qt53"; qt-5.2 still default
Date: Fri, 25 Jul 2014 12:54:59 +0000
Message-ID: <3371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3371
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what i did:
- i added qt 5.3 (kind of a version bump of qt 5.2)
- i built qt53 and qt53Full (both compile & install)
- i've been using qt53 to compile the google game voltair and it worked

warning: qt 5.2 is still the default qt5

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3371
base-commit: 7acfec9e47e9fc44dfc6a5df80a6bf07f2aa8376
