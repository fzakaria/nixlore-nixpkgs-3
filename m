From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Moved myhostname before dns in nsswitch
Date: Tue, 27 Jan 2015 12:41:55 +0000
Message-ID: <6004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6004
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As suggested by @edolstra in #5986.

This fixes emacs being slow to boot due to waiting timeout on resolution of hostname.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6004
base-commit: cd487d64896e19170d41a4dae56fa10bb4a3b7c8
