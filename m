From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darwin: nodejs build fails when applying patch /nix/store/...-no-xcode.patch
Date: Mon, 28 Sep 2015 06:54:46 +0000
Message-ID: <10109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10109
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
./tools/v8-prof/mac-tick-processor: interpreter directive changed from "/bin/sh" to "/nix/store/klck12hfv46k2whk0zg2ggsf086xf2lf-bash-4.3-p42/bin/sh  "
applying patch /nix/store/w9f0cqmzjgpdcyfqaihzf80bdwn7x4xg-no-xcode.patch
patching file tools/gyp/pylib/gyp/xcode_emulation.py
Hunk #1 succeeded at 446 (offset 144 lines).
Hunk #2 succeeded at 579 (offset 152 lines).
Hunk #3 succeeded at 835 with fuzz 2 (offset 153 lines).
Hunk #4 succeeded at 1043 (offset 169 lines).
Hunk #5 FAILED at 1033.
1 out of 5 hunks FAILED -- saving rejects to file tools/gyp/pylib/gyp/xcode_emulation.py.rej
builder for ‘/nix/store/xyawavmz90hkwgwr9dh1nrzz9q08gc83-nodejs-4.1.0.drv’ failed with exit code 1
error: build of ‘/nix/store/xyawavmz90hkwgwr9dh1nrzz9q08gc83-nodejs-4.1.0.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10109
