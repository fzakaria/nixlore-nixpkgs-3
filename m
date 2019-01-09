From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: attr-2.4.48 causes various breakage due to deprecrated attr/xattr.h
Date: Wed, 09 Jan 2019 22:29:42 +0000
Message-ID: <53716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53716
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`attr/xattr.h` was removed in attr-2.4.48: http://git.savannah.nongnu.org/cgit/attr.git/commit/?id=7921157890d07858d092f4003ca4c6bae9fd2c38

x86_64-linux packages who's build log complains about `attr/xattr.h:` in some way:
- [x] areca
- [x] aide
- [x] bcachefs-tools
- [x] diod
- [x] ima-evm-utils
- [x] haskellPackages.xattr
- [x] mhddfs
- [x] smbnetfs
- [x] xfstests

ping PR https://github.com/NixOS/nixpkgs/pull/51962
cc @vaibhavsagar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53716
