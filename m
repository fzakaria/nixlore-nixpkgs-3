From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xserver: make xkbdir configurable
Date: Thu, 24 Dec 2015 12:40:43 +0000
Message-ID: <11930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11930
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need to add custom xkb keyboard layouts, making the search path configurable seems to be the easiest way to to it without resorting to patching files in xkeyboard_config.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11930
base-commit: 37ebb4c2aca8ceb82fa82f48d1d6dc415b3bdc05
