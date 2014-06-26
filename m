From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromium: extensions can't create tray icons
Date: Thu, 26 Jun 2014 08:03:00 +0000
Message-ID: <3092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3092
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using chromium-dev and the hangouts extension doesn't create a tray icon.

It may be related to https://code.google.com/p/chromium/issues/detail?id=374686 but I don't know where libappindicator is coming from.

I recently moved from Ubuntu so it may be that the tray icons never worked and libappindicator needs to be added as a dependency?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3092
