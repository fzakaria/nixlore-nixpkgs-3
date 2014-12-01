From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cloud-init: add expression and service
Date: Mon, 01 Dec 2014 10:39:07 +0000
Message-ID: <5196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5196
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cloud-init designed to run on cloud instances. I do a bunch of stuff to make the system behave well (resize filesystem, set hostname, ssh keys, etc).

I've included a basic configuration, which is the default with NixOS-incompatible modules pruned.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5196
base-commit: 9f30d7d0386cc2621d95ce7501055f4fdc0d3e69
