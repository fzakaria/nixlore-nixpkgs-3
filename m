From: "massimo-zaniboni" <massimo-zaniboni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] redmine: use libc libiconv implementation on Linux.
Date: Fri, 12 Dec 2014 00:40:33 +0000
Message-ID: <5303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5303
X-GitHub-Login: massimo-zaniboni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this patch, on Linux Redmine will use the libiconv version shipped by default with glibc. Without this patch Redmine is not installed on Linux.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5303
base-commit: c96df1fece796e3d5b047f2d8cf9eadfb4c5fe00
