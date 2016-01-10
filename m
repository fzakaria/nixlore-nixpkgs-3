From: "zohl" <zohl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Add ChromiumOS kernels
Date: Sun, 10 Jan 2016 21:18:48 +0000
Message-ID: <12309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12309
X-GitHub-Login: zohl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This set of commits provides ChromiumOS kernels, that have better support for chromebooks hardware than the mainline kernel.
The kernels were tested on chromebook pixel 2015 (samus), so additional efforts may be required in order to make it work on another devices.

The pull request contains:
- kernel 3.14 (full hardware support)
- kernel 3.18 (full hardware support except audio)
- firmware blob for Realtek rt5677 device

To enable sound there are required additional steps that are described in [2].

The kernels are taken from chromiumos project's repository [1], the firmware is taken from Raphael's repository [2].
Many thanks to @abbradar for assistance and sharing knowledge.

[1] https://chromium.googlesource.com/
[2] https://github.com/raphael/linux-samus

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12309
base-commit: c1df52d0215fa95eba566efee9620f511318a4ab
