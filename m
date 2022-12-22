From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dvorak keyboard layout disappeared from NixOS/Xorg
Date: Thu, 22 Dec 2022 00:20:08 +0000
Message-ID: <25526.c1362245329@nixpkgs.nixlore.dev>
In-Reply-To: <25526@nixpkgs.nixlore.dev>
References: <25526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25526#issuecomment-1362245329
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test is failing and blocking the channel. Any ideas?

Here's the job

https://hydra.nixos.org/build/202787191#tabs-summary

Here's the log
[4gfnq33lz3i8g6qyq9a64491s984p8wz-vm-test-run-keymap-dvorak.drv.txt](https://github.com/NixOS/nixpkgs/files/10282601/4gfnq33lz3i8g6qyq9a64491s984p8wz-vm-test-run-keymap-dvorak.drv.txt)

Here's the channel blocker issue
 - https://github.com/NixOS/nixpkgs/issues/207181
