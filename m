From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] xdotool: 2.20110530.1 -> 3.20150503.1
Date: Sat, 12 Sep 2015 11:21:29 +0000
Message-ID: <9819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9819
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new version is required by `rofi-pass`.

However it seems to have a bug with [sending ctrl+key](https://github.com/jordansissel/xdotool/issues/52), so I adapted the chromium test to work around that.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9819
base-commit: 54e430a68959bd090dd31513b91de1f71eb5f0da
