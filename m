From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nfs-utils, rpcbind: Update packages to fix nfs3 test
Date: Mon, 20 Jul 2015 09:37:10 +0000
Message-ID: <8902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8902
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unbreaks the NFSv3 test, which has started to fail since the staging merge due to `rpc.mountd` segfaulting: http://hydra.nixos.org/build/23867058/nixlog/1/raw. I don't know particularly why it was broken there, but updating the packages seems to make it work.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8902
base-commit: 8d507823ca1d2f57d2840bb43c52637bf00315f1
