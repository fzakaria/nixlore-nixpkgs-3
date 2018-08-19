From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] particl-core: 0.16.1 -> 0.16.2
Date: Sun, 19 Aug 2018 10:49:36 +0000
Message-ID: <45279.c414119245@nixpkgs.nixlore.dev>
In-Reply-To: <45279@nixpkgs.nixlore.dev>
References: <45279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45279#issuecomment-414119245
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45279&attempt_id=2f504447-cb68-459b-abae-9dea59418769)

Attempted: particl-qt

Partial log (click to expand)
```
libtool: warning: library '/nix/store/vbn6lk9r12djwhyhp3h4wc3fk2vlkq65-qtbase-5.11.1/lib/libQt5Core.la' was moved.
libtool: warning: library '/nix/store/vbn6lk9r12djwhyhp3h4wc3fk2vlkq65-qtbase-5.11.1/lib/libQt5Core.la' was moved.
libtool:   error: cannot find the library '' or unhandled argument 'DiskArbitration'
make[2]: *** [Makefile:4469: qt/particl-qt] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-particl-qt-0.16.2.0.drv-0/particl-core-0.16.2.0/src'
make[1]: *** [Makefile:11087: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-particl-qt-0.16.2.0.drv-0/particl-core-0.16.2.0/src'
make: *** [Makefile:766: all-recursive] Error 1
builder for '/nix/store/xpnxsbhfy5yghdyjvir6byz5ah062v60-particl-qt-0.16.2.0.drv' failed with exit code 2
error: build of '/nix/store/xpnxsbhfy5yghdyjvir6byz5ah062v60-particl-qt-0.16.2.0.drv' failed
```
