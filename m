From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zfs urgent: 0.7.10 has a bug
Date: Fri, 14 Sep 2018 21:59:30 +0000
Message-ID: <46675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46675
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

A serious bug has just been announced for zfsonlinux version 0.7.10, which is currently included in NixOS unstable.

### Steps to reproduce

I haven't reproduced the bug myself, but there's a clear bug report at https://github.com/zfsonlinux/zfs/issues/7906, and I have a reliable report of the bug being observed by a NixOS user (@clever).

@clefru, could you please take the version of zfs in nixos-unstable back to 0.7.9 until this is resolved?  Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46675
