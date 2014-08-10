From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] teamspeak_client: 3.0.13.1 -> 3.0.16
Date: Sun, 10 Aug 2014 17:07:37 +0000
Message-ID: <3523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3523
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WIP, client segfaults when it's started.

strace: http://bpaste.net/show/588791/ Seems like something goes wrong while reading /tmp/.X11-unix/X0 socket.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3523
base-commit: ed21770eca97b9a87db8f4e4360b952822d022c6
