From: "lostdj" <lostdj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't boot into NixOS
Date: Thu, 17 Dec 2015 16:21:54 +0000
Message-ID: <11788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11788
X-GitHub-Login: lostdj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was lucky enough to login twice, but everything froze. The issue seems to be with laptop display backlight system / service / however it handled, because it's either booting process stops somewhere on 'loading backlight blah blah', or everything becomes completely unresponsive to anything with pressing Fn + 'backlight +/-'.

I'm on ThinkPad W520.
With custom package tree (identical to this repo). Tried to base the build on these two commits: https://github.com/nixos/nixpkgs/commit/33eddc4e906d93ccc1bc6da33e47cf5d35d04c1b and https://github.com/nixos/nixpkgs/commit/93d8671e2c6d1d25f126ed30e5e6f16764330119 Hoping that it was magically fixed in a time between them.

Tried disabling as much as possible in BIOS, turning on/off NV Optimus. Nothing.

I haven't updated since march-may and will try out a stable 15.09 later. But meanwhile, were there any big changes related to this after 15.09?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11788
