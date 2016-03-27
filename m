From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux_chromiumos: require 64bit build host
Date: Sun, 27 Mar 2016 02:24:29 +0000
Message-ID: <14241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14241
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that most all the Hydra build failures were on i686. Sure enough, upstream says that you need an x86_64 machine to build the kernel.

Ref: https://github.com/NixOS/nixpkgs/issues/13559

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14241
base-commit: 32b7b0009f168cb7e020d297c2f336ef352e9ec1
