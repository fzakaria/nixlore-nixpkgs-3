From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix Ardour 3
Date: Sun, 01 Jul 2012 20:17:40 +0000
Message-ID: <29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pinning the version of boost to 1.49 because compilation fails with 1.5:

http://hydra.nixos.org/build/2737557

I don't know where to look to try to fix this, perhaps it is a problem upstream, but this is a beta version of Ardour anyway so I think it's OK to wait until there is a release to see if we need to investigate further.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29
base-commit: 823f7d012b42e3c2cd341eab9e8f9ae09da52f02
