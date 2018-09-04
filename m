From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] binutils: use shared libs
Date: Tue, 04 Sep 2018 19:42:14 +0000
Message-ID: <46056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46056
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fixing https://github.com/NixOS/nixpkgs/issues/44936

I had tested this on a different version of staging, including building various packages with the stdenv, the bootstrap-testing job, etc.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46056
base-commit: b75ea627c6f290c0764d5ab8103dfd82ca309caa
