From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ranger: can't open tar files (less -R: command not found)
Date: Wed, 24 Feb 2016 22:43:52 +0000
Message-ID: <13436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13436
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- Kernel: Linux chimera 4.4.1 #1-NixOS SMP Sun Jan 31 19:29:37 UTC 2016 x86_64 GNU/Linux
- System: 16.03.git.8e784ea (Emu)
- Nix version: nix-env (Nix) 1.11.1
- Nixpkgs version: 16.03.git.8e784ea
## Describe your issue here

Opening tars with ranger doesn't work
### Expected result
- tar is opened
### Actual result
- screen flashes
- upon exiting, you see the error:

```
/bin/sh: less -R: command not found
tar: write error
```
### Steps to reproduce
- Open ranger in a directroy with a tar file.
- Attempt to open tar file in ranger

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13436
