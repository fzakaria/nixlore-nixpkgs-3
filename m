From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meson: fix rpath fixup
Date: Sun, 25 Feb 2018 04:12:35 +0000
Message-ID: <35513.c368281726@nixpkgs.nixlore.dev>
In-Reply-To: <35513@nixpkgs.nixlore.dev>
References: <35513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35513#issuecomment-368281726
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35513&attempt_id=04d21874-1892-498c-a19c-dba65693ed39)

Partial log (click to expand)
```
[ 34%] Building CXX object Source/WebCore/CMakeFiles/WebCoreDerivedSources.dir/__/__/DerivedSources/WebCore/JSDOMWindow.cpp.o
building of '/nix/store/qx995j564zgh9zxwrcdkxf1xphhcagn0-webkitgtk-2.18.6.drv' timed out after 3200 seconds
cannot build derivation '/nix/store/m8llyhcp9lmfd8nhhna0dz6k7bww1ik6-epiphany-3.26.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/iqh4y59nlzj8m9w2faa101k7xkgz3vib-gnome-online-accounts-3.26.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/axzj4942k9pj21acysib684mygg51pgq-libgdata-0.17.9.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nr5bpk8ykxc10h773cy2692mcvdi8ppj-evolution-data-server-3.26.3.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/yidvah15b2z8p8y0ss9zwx7ryjn0fak1-tracker-miners-2.0.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2akn5zkh9p4a37cmlc3pyfn6cq5mcz37-nautilus-3.26.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qazq1j4h4v2jy3fqvnirsb6vr3yvw7pz-deja-dup-36.3.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/m8llyhcp9lmfd8nhhna0dz6k7bww1ik6-epiphany-3.26.4.drv', '/nix/store/qazq1j4h4v2jy3fqvnirsb6vr3yvw7pz-deja-dup-36.3.drv' failed
```
