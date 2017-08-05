From: "mkocha2" <mkocha2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hplip broken in 17.03
Date: Sat, 05 Aug 2017 18:33:57 +0000
Message-ID: <27968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27968
X-GitHub-Login: mkocha2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Using http://nixos.org/channels/nixos-17.03/nixexprs.tar.xz:

```
/tmp/nix-build-hplip-3.16.5.drv-0/hplip-3.16.5/missing: line 52: autoconf: command not found
/tmp/nix-build-hplip-3.16.5.drv-0/hplip-3.16.5/missing: line 52: automake-1.11: command not found
WARNING: `autoconf' is missing on your system.  You should only need it if
         you modified `configure.in'.  You might want to install the
         `Autoconf' and `GNU m4' packages.  Grab them from any GNU
         archive site.
WARNING: `automake-1.11' is missing on your system.  You should only need it if
         you modified `Makefile.am', `acinclude.m4' or `configure.in'.
         You might want to install the `Automake' and `Perl' packages.
         Grab them from any GNU archive site.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27968
