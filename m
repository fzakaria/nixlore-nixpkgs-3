From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ardour: give it all the libs it asks for. ardour3: bugfix
Date: Thu, 28 May 2015 01:14:11 +0000
Message-ID: <8029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8029
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest ardour3 release loses audio and midi
files under some conditions.
https://github.com/Ardour/ardour/commit/7024232855d268633760674d34c096ce447b7240
fixes that.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8029
base-commit: da4177c36ebe975f482bee9b4c4f3d2a7a81e045
