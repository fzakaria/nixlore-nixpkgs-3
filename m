From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: f2fs support in nixos
Date: Tue, 25 Mar 2014 21:05:18 +0000
Message-ID: <2033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2033
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to have the option of putting **/** on on f2fs. I have the f2fs tools in nixpgs https://github.com/NixOS/nixpkgs/commit/be821ba0bfc8068d9d9de1117963ef1295626a12, and I've tried to add an appropriate module for initrd support  https://github.com/ehmry/nixpkgs/commit/dd3dac1554ecb93abe4864ff45de790655426820.

I created a liveCD and was able to mount and install to an f2fs partition but when I rebooted the filesystem failed to mount because fsck.f2fs was missing from the initrd.

I think I've done the module that installs the utils to the initrd correctly but I'm not sure if its available during the livecd install.

So am I doing this right? I don't know how to get the modules into effect.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2033
