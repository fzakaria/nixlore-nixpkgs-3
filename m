From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: garbage-collected kernels outdate bootloader entries
Date: Tue, 15 Jan 2019 02:58:39 +0000
Message-ID: <53982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53982
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I had a problem with kernel/wifi drivers but felt confident I could fix it as I had 4/5 entries appear in bootloader. In the end only one was working since older kernels had been garbage-collected.

This gives a false sense of security as I thought I could fall back 4/5 generations while I had only one.
I understand regenerating the bootloader entries on garbage collection might be problematic too as it's a sensitive part. Just wanted to make an issue as the problem seemed to stir interest on irc.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53982
