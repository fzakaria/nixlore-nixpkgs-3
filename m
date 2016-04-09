From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] PINE64: Kernel init
Date: Sat, 09 Apr 2016 00:14:57 +0000
Message-ID: <14548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14548
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am giving this a shot.
The PINE is a relatively new SoC.

I am thinking this should work similarly to the Raspberry Pi support.

A 3.10 kernel that works on the PINE can be found here:
http://forum.pine64.org/showthread.php?tid=343

The kernel needs to be built on an ARM system from what I can tell. Will use my existing Raspberry Pi to do so and then see if the kernel works on the PINE.

If anybody would like to contribute, you are more than welcome.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14548
base-commit: bd4720a7d6248ca01996fe801e5edfe5ce1804b7
