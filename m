From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: build=host=x86 target=arm python
Date: Fri, 30 Nov 2018 19:42:39 +0000
Message-ID: <51295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51295
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Hello,

I am looking for a way to get build=host=x86 target=arm python. 
Any ideas?

Tried pkgsCross.armv7l-hf-multiplatform.buildPackages.targetPackages.python but this gives build=x86 host=target=arm which I believe is the same as pkgsCross.armv7l-hf-multiplatform.python.

best.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51295
