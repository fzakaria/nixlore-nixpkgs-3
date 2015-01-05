From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texLive: use more system packages
Date: Mon, 05 Jan 2015 06:12:58 +0000
Message-ID: <5586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5586
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Watching the configure script scroll by, I noticed `checking for generic libraries to build... lua52 luajit libpng gd cairo teckit`. And sure enough, the bundle contains source for all those libraries (and more!), and the build proceeded to build all of those things, even though many of them already exist in nixpkgs. Is there a reason for this? What a terrifying build process!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5586
