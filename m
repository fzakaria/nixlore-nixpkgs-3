From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add hostname to /etc/hosts
Date: Mon, 26 Jan 2015 11:04:38 +0000
Message-ID: <5986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5986
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Emacs was slow because the hostname wasn't in /etc/hosts, and I suppose some other tools expect it too.

From what I remember, it's standard practice in arch. Can someone confirm this is right?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5986
base-commit: 2c35ed39296f2afc49b37b092a248804be343391
