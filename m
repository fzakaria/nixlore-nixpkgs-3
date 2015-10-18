From: "telotortium" <telotortium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xf86-video-ast: 0.98.0 -> 1.1.5
Date: Sun, 18 Oct 2015 07:43:05 +0000
Message-ID: <10451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10451
X-GitHub-Login: telotortium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix failure of 0.98.0 to compile with NixOS 15.09 (due to referencing a
symbol `IOADDRESS` that has been removed from X.org drivers).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10451
base-commit: 1145130e9b55667de80b3e34ff1f99a167af0145
