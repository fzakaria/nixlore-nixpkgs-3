From: "savannidgerinel" <savannidgerinel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Derivation for ZenStates
Date: Wed, 22 Apr 2020 16:01:20 +0000
Message-ID: <85789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85789
X-GitHub-Login: savannidgerinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

ZenStates is a Python application for manipulating the various AMD processor settings.

In particular, it is valuable on AMD-based Lenovo systems (such as my own) for disabling the C6 sleep state, which appears to have implementaiton defects. Disabling C6 appears to reduce the frequency at which buggy implementations fail to awake from sleep mode.

Since I have one of the affected systems and am now using ZenStates, I volunteer to write the derivation.

**Metadata**

* homepage URL: https://github.com/r4m0n/ZenStates-Linux
* source URL: https://github.com/r4m0n/ZenStates-Linux
* license: mit
* platforms: linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85789
