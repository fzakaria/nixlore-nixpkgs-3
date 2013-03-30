From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add xf86videodummy and xf86inputvoid to xorg overrides (pixman fix)
Date: Sat, 30 Mar 2013 10:56:54 +0000
Message-ID: <423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now xf86videodummy and xf86inputvoid compiles and we can run dummy xorgserver as non root user (usefull for vnc, xpra, nx,...)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/423
base-commit: 6692fbd0aea90f736f6cbe77d7bb636c7d73786c
