From: "lostdj" <lostdj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bittorrentsync: fix storage_path
Date: Fri, 19 Sep 2014 14:19:47 +0000
Message-ID: <4168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4168
X-GitHub-Login: lostdj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this path is a symlink, btsync won't be able to read it if it's not ending with "/".

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4168
base-commit: 9f12c8bde8dfee61dfbf3c03e4d7f0b494f773d1
