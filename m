From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] backport trezord: 2.0.19 -> 2.0.24
Date: Sat, 10 Nov 2018 19:09:14 +0000
Message-ID: <49833.c437612204@nixpkgs.nixlore.dev>
In-Reply-To: <49833@nixpkgs.nixlore.dev>
References: <49833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49833#issuecomment-437612204
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49833&attempt_id=40c04cee-7fe7-4ed1-98ad-0f4d5825c348)

Attempted: trezord

Partial log (click to expand)
```
/nix/store/gkrlw84cgrgi78fqlsrldy7sa063c6w9-trezord-go-2.0.24/share/go/src/github.com/trezor/trezord-go/release/macos/flat-install/install.pkg/scripts/postinstall: interpreter directive changed from "/bin/sh" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/sh"
/nix/store/gkrlw84cgrgi78fqlsrldy7sa063c6w9-trezord-go-2.0.24/share/go/src/github.com/trezor/trezord-go/release/macos/flat-install/install.pkg/scripts/preinstall: interpreter directive changed from "/bin/sh" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/sh"
/nix/store/gkrlw84cgrgi78fqlsrldy7sa063c6w9-trezord-go-2.0.24/share/go/src/github.com/trezor/trezord-go/release/macos/flat-uninstall/uninstall.pkg/scripts/postinstall: interpreter directive changed from "/bin/sh" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/sh"
/nix/store/gkrlw84cgrgi78fqlsrldy7sa063c6w9-trezord-go-2.0.24/share/go/src/github.com/trezor/trezord-go/release/macos/release.sh: interpreter directive changed from "/bin/sh" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/sh"
/nix/store/gkrlw84cgrgi78fqlsrldy7sa063c6w9-trezord-go-2.0.24/share/go/src/github.com/trezor/trezord-go/release/windows/libwdi/autogen.sh: interpreter directive changed from "/bin/sh" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/sh"
/nix/store/gkrlw84cgrgi78fqlsrldy7sa063c6w9-trezord-go-2.0.24/share/go/src/github.com/trezor/trezord-go/release/windows/libwdi/bootstrap.sh: interpreter directive changed from "/bin/sh" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/sh"
/nix/store/gkrlw84cgrgi78fqlsrldy7sa063c6w9-trezord-go-2.0.24/share/go/src/github.com/trezor/trezord-go/release/windows/libwdi/libwdi/vid_data.sh: interpreter directive changed from "/bin/sh" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/sh"
/nix/store/gkrlw84cgrgi78fqlsrldy7sa063c6w9-trezord-go-2.0.24/share/go/src/github.com/trezor/trezord-go/release/windows/release.sh: interpreter directive changed from "/bin/sh" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/gkrlw84cgrgi78fqlsrldy7sa063c6w9-trezord-go-2.0.24...
/nix/store/qhg306i2j4fvxn1an9bpbjcrj4a8cl53-trezord-go-2.0.24-bin
```
