From: "Raahul-Kumar" <Raahul-Kumar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Libreoffice still does not build
Date: Sun, 26 Jan 2014 13:11:42 +0000
Message-ID: <1600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1600
X-GitHub-Login: Raahul-Kumar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm persisting in attempting to build Libreoffice. The new error message is

checking for ant... /nix/store/y6ncsi71j48lwbl4p3hivca7z2xdqmss-ant-1.9.3/bin/ant
checking if /nix/store/y6ncsi71j48lwbl4p3hivca7z2xdqmss-ant-1.9.3/bin/ant works... Ant works
checking Ant lib directory... configure: error: Ant libraries not found!
Error running configure at ./autogen.sh line 192.
builder for `/nix/store/yh1pc16hiqrr8zr3id7mc0nqwwrx19gq-libreoffice-4.0.5.2.drv' failed with exit code 25
cannot build derivation`/nix/store/nkpr8nazw2hj708hr5wdm346b029nb17-system-path.drv': 1 dependencies couldn't be built
cannot build derivation `/nix/store/9l85dmwplz0yxzhxkjknxds6z87nx65h-nixos-14.02pre38596.1dd0e05.drv': 1 dependencies couldn't be built
error: build of`/nix/store/9l85dmwplz0yxzhxkjknxds6z87nx65h-nixos-14.02pre38596.1dd0e05.drv' failed

So it now finds the correct version of ant, yet it cannot find ant libraries. What do I need to do to fix that?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1600
