From: "akaWolf" <akaWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] deadbeef: ape plugin fix
Date: Sun, 31 Jan 2016 09:20:17 +0000
Message-ID: <12712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12712
X-GitHub-Login: akaWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix APE plugin for deadbeef.
As you can see http://hydra.nixos.org/build/31230604/nixlog/1/raw
deadbeef require yasm for build that plugin.
Just give him yasm.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12712
base-commit: f7af2272a2ea8f12eecd337aee046345172bebec
