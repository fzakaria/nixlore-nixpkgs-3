From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clisp-2.49 doesn't work with PaX on nixos-unstable
Date: Sat, 13 Aug 2016 14:22:30 +0000
Message-ID: <17713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17713
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

As per the title:

`Aug 13 23:50:54 spaceserv kernel: grsec: denied RWX mmap of <anonymous mapping> by /nix/store/5fy4swr6j4nll97nja1ma1w70pvnylcx-clisp-2.49/lib/clisp-2.49/base/lisp.run[lisp.run:10845] uid/euid:30001/30001 gid/egid:30000/30000, parent /nix/store/pb0rmdf2dq0g7jgczjicbndb3z5xqvrb-gnumake-4.2.1/bin/make[make:10842] uid/euid:30001/30001 gid/egid:30000/30000`
### Steps to reproduce
## Technical details
- System: (NixOS: 16.09pre88185.52a875f (Flounder))

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17713
