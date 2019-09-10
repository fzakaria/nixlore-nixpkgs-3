From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] fix wine
Date: Tue, 10 Sep 2019 03:21:54 +0000
Message-ID: <68397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68397
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes building wine4 on darwin and also adds wine3 back, as wine4
built with nix fails to run some programs that wine3 is capable of. As such
we add `wine3` back in.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68397
base-commit: ac82b1216cab62e3bdc99c2db68e8b59ee86ff9e
