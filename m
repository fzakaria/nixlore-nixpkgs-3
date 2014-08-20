From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add pyuv.
Date: Wed, 20 Aug 2014 20:13:02 +0000
Message-ID: <3697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3697
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pyuv is a Python interface to libuv, a cross-platform asychronous I/O library.

This also adds the latest version of libuv, because pyuv requires the recently added uv_udp_try_send() function.

The setup.py is tweaked to that the system version of libuv is used, instead of tying to fetch one with git.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3697
base-commit: c198a3689890e5b9395480aaae644acd7d3bd675
