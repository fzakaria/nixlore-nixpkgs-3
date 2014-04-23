From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux: Enable NFSv4.1, v4.2 clients and swap on NFS
Date: Wed, 23 Apr 2014 19:47:16 +0000
Message-ID: <2365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2365
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm only enabling for kernels >= 3.11 to be conservative, because clients and
servers automatically negotiate and use the highest mutually supported version
by default, but only in kernel 3.11 server NFSv4.1 support actually became RFC
compliant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2365
base-commit: a1a9f3f14abc58ccfdaf414a6580d98babe7916d
