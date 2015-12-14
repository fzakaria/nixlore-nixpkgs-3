From: "rick68" <rick68@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Update containers.nix
Date: Mon, 14 Dec 2015 13:25:28 +0000
Message-ID: <11705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11705
X-GitHub-Login: rick68
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When we create a new container, we want to record the brief name in /etc/hosts for use.  But this records the container's local address in host's /etc/hosts, this IP we can‘t access from host side, so instead of the container's host address.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11705
base-commit: 1ae8f0f0f73879da27b4440371383a9376a2932a
