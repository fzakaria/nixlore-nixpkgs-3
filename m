From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installation of iterm2 fails with "ld: unknown option: -isysroot"
Date: Fri, 23 Feb 2018 18:34:10 +0000
Message-ID: <35412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35412
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Installation of iterm2 fails. The errors are
```
ld: unknown option: -isysroot
Command /Applications/Xcode.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/ld failed with exit code 1

** BUILD FAILED **


The following build commands failed:
	Ld build/Deployment/image_decoder normal x86_64
(1 failure)
make: *** [Makefile:35: Deployment] Error 65
builder for ‘/nix/store/wayzykp0ikjlkbgw6ad0sc40ydmjklg1-iterm2-3.0.14.drv’ failed with exit code 2
error: build of ‘/nix/store/wayzykp0ikjlkbgw6ad0sc40ydmjklg1-iterm2-3.0.14.drv’ failed
```


### Steps to reproduce
nix-env -i iterm2


## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.4.0, macOS 10.13.3`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(avorobiev): `"nixpkgs-18.03pre129189.c2fbd472a4e"`
 - nixpkgs: `/Users/avorobiev/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35412
