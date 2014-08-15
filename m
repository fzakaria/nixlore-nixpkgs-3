From: "chrisfarms" <chrisfarms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fix gox being a cross compile tool without a cross compilation toolchain
Date: Fri, 15 Aug 2014 01:46:57 +0000
Message-ID: <3600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3600
X-GitHub-Login: chrisfarms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The gox package is currently pretty useless, since it is a tool that helps with cross compiling Go, yet doesn't actually have the capability to cross compile.

This patch gives gox's it's own `$GOROOT`  to cross-compilify.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3600
base-commit: 82666653d2be41b1fcf9cb4e54eedefd95860405
