From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] update xpra to latest stable version 0.14.19 from 0.11.6
Date: Wed, 25 Feb 2015 04:20:01 +0000
Message-ID: <6558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6558
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

new version requires libxkbfile library
new version does not seem to have option for --enable-Xdummy
new version uses .xz instead of .gz archive file format

addresses #6555

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6558
base-commit: 9240070334d27f82497d8f3ed48ab733215bd4fd
