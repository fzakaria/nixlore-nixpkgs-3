From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fix keepassx under gcc 4.8
Date: Tue, 21 Jan 2014 21:21:34 +0000
Message-ID: <1564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1564
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It didn't build because it didn't find getpid, which was probably previously there due to some indirect header include.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1564
base-commit: c373a49b10c8f854adcbf895916a9b53d33b8db7
