From: "mwilson-ns" <mwilson-ns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installation fails with empty error message
Date: Wed, 06 May 2015 18:01:58 +0000
Message-ID: <7733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7733
X-GitHub-Login: mwilson-ns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Note** -- this is a dupe of https://github.com/NixOS/nix/issues/527, but I thought it might be more appropriate here:

I'm having difficulty installing, and there are no error diagnostics to provide further information.
- I'm using Arch Linux
- uname -a: Linux octet 3.19.3-3-ARCH #1 SMP PREEMPT Wed Apr 8 14:10:00 CEST 2015 x86_64 GNU/Linux

```
[mwilson@octet nix-1.8-x86_64-linux]$ pwd
/home/mwilson/nix/nix-1.8-x86_64-linux
[mwilson@octet nix-1.8-x86_64-linux]$ ls
install  store
[mwilson@octet nix-1.8-x86_64-linux]$ ./install 
performing a single-user installation of Nix...
copying Nix to /nix/store..........................
initialising Nix database...
installing ‘nix-1.8’
building path(s) ‘/nix/store/l1jay99nhry9n4y1d7wij405q8rp2p9p-user-environment’
killing process 16684
error: 
./install: unable to install Nix into your default profile
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7733
