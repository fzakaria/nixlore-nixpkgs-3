From: "carloabelli" <carloabelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cups-brother-hl3140cw fails to build
Date: Tue, 27 Aug 2019 17:32:12 +0000
Message-ID: <67577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67577
X-GitHub-Login: carloabelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`cups-brither-hl3140cw` fails to build.

**To Reproduce**
Steps to reproduce the behavior:
1. Run `nix-env -iA nixos.cups-brither-hl3140cw`

**Expected behavior**
Package installs normally.

**Additional context**
Error message:

```
installing 'cups-brother-hl3140cw'
these derivations will be built:
  /nix/store/4ck4f2icn5nbb1jpw7sghxq6p81vfia2-hl3140cwcupswrapper-1.1.4-0.i386.deb.drv
  /nix/store/bxkska991zfip1c4lb2yk0v0fvv2y67i-a2ps-4.14.drv
  /nix/store/chl3fbc2r7nnfsjdiz8agcq0g939qm1s-hl3140cw_cupswrapper_GPL_source_1.1.4-0.tar.gz.drv
  /nix/store/cmcgf2wyckbp6xcfix0qh1q5if2cgd7i-hl3140cwlpr-1.1.2-1.i386.deb.drv
  /nix/store/9p29lzxyldmw05cl5jmnqcqdkzlb6sxf-cups-brother-hl3140cw.drv
these paths will be fetched (17.47 MiB download, 41.30 MiB unpacked):
  /nix/store/0qqjr2h8gzgpg7l2yf6h917lcwkwc3fz-ghostscript-9.26
  /nix/store/qgv6wn83y6hkmxc8kxp4griwxdrsf3s7-cups-2.2.11-dev
copying path '/nix/store/qgv6wn83y6hkmxc8kxp4griwxdrsf3s7-cups-2.2.11-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/0qqjr2h8gzgpg7l2yf6h917lcwkwc3fz-ghostscript-9.26' from 'https://cache.nixos.org'...
building '/nix/store/bxkska991zfip1c4lb2yk0v0fvv2y67i-a2ps-4.14.drv'...
building '/nix/store/chl3fbc2r7nnfsjdiz8agcq0g939qm1s-hl3140cw_cupswrapper_GPL_source_1.1.4-0.tar.gz.drv'...
building '/nix/store/4ck4f2icn5nbb1jpw7sghxq6p81vfia2-hl3140cwcupswrapper-1.1.4-0.i386.deb.drv'...
building '/nix/store/cmcgf2wyckbp6xcfix0qh1q5if2cgd7i-hl3140cwlpr-1.1.2-1.i386.deb.drv'...
while setting up the build environment: executing '/nix/store/0ds7prxc5w2wa9hx9r9vmxz6dp3lpsj3-bash-4.4-p23/bin/bash': Exec format error
while setting up the build environment: executing '/nix/store/0ds7prxc5w2wa9hx9r9vmxz6dp3lpsj3-bash-4.4-p23/bin/bash': Exec format error
while setting up the build environment: executing '/nix/store/0ds7prxc5w2wa9hx9r9vmxz6dp3lpsj3-bash-4.4-p23/bin/bash': Exec format error
builder for '/nix/store/bxkska991zfip1c4lb2yk0v0fvv2y67i-a2ps-4.14.drv' failed with exit code 1
builder for '/nix/store/chl3fbc2r7nnfsjdiz8agcq0g939qm1s-hl3140cw_cupswrapper_GPL_source_1.1.4-0.tar.gz.drv' failed with exit code 1
cannot build derivation '/nix/store/9p29lzxyldmw05cl5jmnqcqdkzlb6sxf-cups-brother-hl3140cw.drv': 1 dependencies couldn't be built
error: build of '/nix/store/9p29lzxyldmw05cl5jmnqcqdkzlb6sxf-cups-brother-hl3140cw.drv' failed
```

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.9-hardened, NixOS, 19.09pre190687.3f4144c30a6 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre190687.3f4144c30a6"`
 - channels(carloabelli): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: cups-brother-hl3140cw
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67577
