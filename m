From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Tmp
Date: Fri, 25 Jul 2014 14:07:24 +0000
Message-ID: <3375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3375
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made an option to mount a tmpfs on /tmp as per systemd's example implementation.
While I was doing that I noticed that /tmp cleaning could be moved into systemd's tmpfiles.d system, so I did that too.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3375
base-commit: 7acfec9e47e9fc44dfc6a5df80a6bf07f2aa8376
