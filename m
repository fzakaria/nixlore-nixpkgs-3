From: "bstrik" <bstrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sane backends: libusb libraries are not visible
Date: Sat, 07 Feb 2015 20:37:43 +0000
Message-ID: <6223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6223
X-GitHub-Login: bstrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a build of libusb (libusb-compat) the package is correctly created in the /nix/store. The libraries are indeed present.
However they are not accessible in the nix environment.
I get: libusb-0.1.so.4 => not found
The only libraries visible are those of the libusb1 (libusb) package.
I think this is a bug in the build process or the way the package is constructed.
I desperately need the libusb-compat libraries for my software.
Can someone have a look at this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6223
