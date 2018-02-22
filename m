From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-broker: 9 -> 11
Date: Thu, 22 Feb 2018 09:41:11 +0000
Message-ID: <35325.c367623259@nixpkgs.nixlore.dev>
In-Reply-To: <35325@nixpkgs.nixlore.dev>
References: <35325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35325#issuecomment-367623259
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35325&attempt_id=66809e67-06ab-46c4-9558-86a9ca1fa270)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cm6ak6lyc2vp3h723a2h4vjy7558h5y7-dbus-broker-11
shrinking /nix/store/cm6ak6lyc2vp3h723a2h4vjy7558h5y7-dbus-broker-11/bin/dbus-broker-launch
shrinking /nix/store/cm6ak6lyc2vp3h723a2h4vjy7558h5y7-dbus-broker-11/bin/dbus-broker
gzipping man pages under /nix/store/cm6ak6lyc2vp3h723a2h4vjy7558h5y7-dbus-broker-11/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cm6ak6lyc2vp3h723a2h4vjy7558h5y7-dbus-broker-11/lib  /nix/store/cm6ak6lyc2vp3h723a2h4vjy7558h5y7-dbus-broker-11/bin
patching script interpreter paths in /nix/store/cm6ak6lyc2vp3h723a2h4vjy7558h5y7-dbus-broker-11
checking for references to /build in /nix/store/cm6ak6lyc2vp3h723a2h4vjy7558h5y7-dbus-broker-11...
/nix/store/cm6ak6lyc2vp3h723a2h4vjy7558h5y7-dbus-broker-11
```
