From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PS/2 Microsoft keyboard stopped working in init ramdisk
Date: Sat, 25 Jan 2014 12:20:04 +0000
Message-ID: <1592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1592
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the `stdenv-updates` merge, my keyboard no longer works in the init ramdisk, which is bad, because I need it to enter the pass phrase for my encrypted root partition. It's a split-hand Microsoft keyboard that's connected to the machine via PS/2. (A comparable USB keyboard works fine; it's just the PS/2 one that seems dead.) I've had a similar problem before (see https://github.com/NixOS/nixpkgs/issues/1405), which was solved when 152da7671cf659a403e5d561ca1bc69940a7e90d switched the appropriate kernel module from `xtkbd` to `atkdb`. But what do I do now? Any suggestions, anyone?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1592
