From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Rasdaemon
Date: Mon, 25 Jun 2018 23:09:23 +0000
Message-ID: <42592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42592
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`mcelog` is available in `nixpkgs`, but the utility has been deprecated in favor of `rasdaemon`. In particular, Rasdaemon has better support for AMD cards. No `rasdaemon` package currently exists in `nixpkgs`.

There is a Arch Linux PKGBUILD [here](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=rasdaemon).

Unfortunately, performing a manual install did not go well for me:
```
sudo make install
Making install in libtrace
make[1]: Entering directory '/home/matt/Downloads/rasdaemon-0.6.0/libtrace'
  AR       libtrace.a
make[1]: *** [Makefile:399: libtrace.a] Error 1
make[1]: Leaving directory '/home/matt/Downloads/rasdaemon-0.6.0/libtrace'
make: *** [Makefile:677: install-recursive] Error 1
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42592
