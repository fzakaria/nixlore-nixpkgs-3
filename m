From: "chexxor" <chexxor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation for Multi-user Support is Incorrect
Date: Thu, 28 Nov 2013 01:08:47 +0000
Message-ID: <1288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1288
X-GitHub-Login: chexxor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Creating an issue just so this is logged somewhere.

I tried to set up multi-user Nix on Xubuntu by following the Nix manual, but it didn't work. I tried this last week, and I didn't take notes, but I believe one problem was related to Nix store ownership.

This guy made multi-user Nix work, but he made many changes, not documented in the manual - http://sandervanderburg.blogspot.tw/2013/06/setting-up-multi-user-nix-installation.html

He said he would push his work upstream, but it seems he didn't. Here's the commit in his fork: https://github.com/svanderburg/nix/commit/7ab1054e6cae7a8c48fd907d98a0ed8642026311

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1288
