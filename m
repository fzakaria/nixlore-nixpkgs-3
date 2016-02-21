From: "mjhoy" <mjhoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mdk: new package
Date: Sun, 21 Feb 2016 19:50:47 +0000
Message-ID: <13325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13325
X-GitHub-Login: mjhoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this adds GNU's [MDK](http://www.gnu.org/software/mdk/mdk.html) suite.

a few notes:
- I have declared `stdenv.lib.platforms.all` but have only tested on darwin 10.9 (and it builds and runs fine). I can test on linux tomorrow if you are interested.
- I think many more dependencies may be added (guile, gtk, etc). This adds `mixasm`, `mixvm` binaries, and a few things to `share` (such as an emacs module).

thanks. also, this is my first pull request, apologies if this isn't how it is done.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13325
base-commit: 1d1075b8ce96c22097d101a8fb21090a96c56d16
