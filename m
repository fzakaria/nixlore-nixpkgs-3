From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] i2c-tools, read-edid: New packages
Date: Sun, 17 May 2015 23:03:05 +0000
Message-ID: <7880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7880
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`i2c-tools` is a handy package for hacking on ARM boards. `read-edid` is a dependency of that and useful on it's own as well.

I tested various commands from these on both ARM and x86_64, and also tested that `vbetool` (the only other dependency of `libx86`) still works on my x86_64 laptop.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7880
base-commit: 2dfb657b94fd4f0421447715a693acc39da09244
