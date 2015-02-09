From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stage-1-init: better warnings
Date: Mon, 09 Feb 2015 18:48:39 +0000
Message-ID: <6266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6266
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Suppress spurious LVM FD3 warning: 
  See https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=432986
- Warn when device doesn't come online

This may help #6265

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6266
base-commit: 88d508ae402407ccb3799a2ceceec1e5f4ffc0a0
