From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Perl5: it is not possible to access the gdbm library
Date: Sun, 28 Sep 2014 20:02:11 +0000
Message-ID: <4311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4311
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is program I want to install on nixos. The problem is that this program depends on `GDBM_File`, which is a perl module to  access the `gdbm` library. `GDBM_File` should be provided by the `perl` package.

I have tried to add `gdbm` as a build input dependency to `perl`, but it does not work. `nix-build` gives the error: `infinite recursion encountered`. So I do not know how to fix this.

Please, add support to `GDBM_File` in the `perl` package.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4311
