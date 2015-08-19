From: "maggesi" <maggesi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dropbox stopped working since update to 3.8.5 on 32 bit machine
Date: Wed, 19 Aug 2015 11:17:08 +0000
Message-ID: <9338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9338
X-GitHub-Login: maggesi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropbox does not work for me after the last update to version to 3.8.5 (commit 150cbd6a65660f10b938a250a103501937a9bdd7).

The daemon starts, but no activity at all can be observed (it doesn't sync nor start the notification applet).

If I start the old version that I still have in the store (3.6.9) it works.

I run nixos on 32bit.

I made several attempt:
- unlink/relink the computer from the dropbox site;
- restart with fresh ~/.dropbox and ~/Dropbox dirs;
- etc.

Nothing works.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9338
