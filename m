From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Build junit rather than downloading binaries
Date: Sun, 10 Aug 2014 00:55:50 +0000
Message-ID: <3510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3510
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be pretty safe. There's a slight difference in the product in that the old one produced junit.jar and hamcrest.jar, whereas this one produces junit-4.11.jar and hamcrest-1.3.jar. The only junit dependency I could find in nixpkgs (junixsocket) didn't seem to mind, though.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3510
base-commit: 2f056c5237139b8353153c0359b37d3f79fa72a1
