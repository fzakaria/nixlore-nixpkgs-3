From: "4e6" <4e6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rq: build error when checking hashes
Date: Tue, 14 Mar 2017 21:19:01 +0000
Message-ID: <23899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23899
X-GitHub-Login: 4e6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Got an error trying to install `rq`
Fails on channel nixos-17.03 as well as on master

```
nix-env -i rq
...
output path ‘/nix/store/6x2bagn4ijyhg1am3pi57cdy5hz2gb61-rq-0.9.2-fetch’ has r:sha256 hash ‘0y6y66mfnlpks7bhvf6kdp5smnl0jfglq4iv2z49wjr6dv10c65p’ when ‘1pci9iwf4y574q32b05gbc490iqw5i7shvqgb1gblchrihvlkddq’ was expected
cannot build derivation ‘/nix/store/mdz29fvczm0mqybk35snynx76bifk4cr-rq-0.9.2.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/mdz29fvczm0mqybk35snynx76bifk4cr-rq-0.9.2.drv’ failed
```


### Steps to reproduce

```
nix-env -i rq
```


## Technical details

* System: Arch Linux 4.10.1-1-ARCH
* Nix version: 1.11.7
* Nixpkgs version: "17.03beta320.ade5837"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23899
