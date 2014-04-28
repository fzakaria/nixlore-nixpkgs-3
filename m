From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fix GNUnet missing dependencies
Date: Mon, 28 Apr 2014 19:21:22 +0000
Message-ID: <2438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2438
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libgnurl is essential for bootstrapping a new node (to download the hostlist)

gnutls is needed by gnunet-gns-proxy.

I left out bluetooth and gstreamer, which gnunet can also use.

Also, sort the dependencies alphabetically.

I tested this commit cherry-picked to 14.04, but haven't tested it directly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2438
base-commit: 8f5fea5ab01106f4043b0e2dbac07d10017c1c22
