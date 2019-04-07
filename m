From: "jacereda" <jacereda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't build netbsd.make on Darwin
Date: Sun, 07 Apr 2019 23:10:06 +0000
Message-ID: <59141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59141
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
checking whether we are using the GNU C compiler... yes
checking whether clang accepts -g... yes
checking how to run the C preprocessor... clang-cpp
configure: error: C preprocessor "clang-cpp" fails sanity check
builder for '/nix/store/mjhazwyzfsx7ikfwy0j8rqxxyg0pdpaf-make-netbsd-8.0.drv' failed with exit code 1
cannot build derivation '/nix/store/9wfiplmj7j49isaiiynad9l8ln5md5v0-make-netbsd-8.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/9wfiplmj7j49isaiiynad9l8ln5md5v0-make-netbsd-8.0.drv' failed
```

### Steps to reproduce

`nix-shell -p netbsd.make`

## Technical details

```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.5.0, macOS 10.14.4`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2`
 - channels(jacereda): `""`
 - nixpkgs: `/Users/jacereda/src/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59141
