From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libevdev: 1.5.9 -> 1.6.0
Date: Sun, 11 Nov 2018 03:31:08 +0000
Message-ID: <50068.c437640859@nixpkgs.nixlore.dev>
In-Reply-To: <50068@nixpkgs.nixlore.dev>
References: <50068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50068#issuecomment-437640859
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50068&attempt_id=15d2912a-5745-44a3-81f9-0868b352c85d)

Attempted: wireshark, openshot-qt, konsole

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/snfkc9s61akinw6dcpzyr9ibjkajl6xf-qtwebkit-5.212-alpha-01-26-2018-dev/lib
patching script interpreter paths in /nix/store/snfkc9s61akinw6dcpzyr9ibjkajl6xf-qtwebkit-5.212-alpha-01-26-2018-dev
checking for references to /build in /nix/store/snfkc9s61akinw6dcpzyr9ibjkajl6xf-qtwebkit-5.212-alpha-01-26-2018-dev...
postPatchMkspecs
Moving /nix/store/bkmi4wfh1nzwajcjjwg8lahg6cwll14s-qtwebkit-5.212-alpha-01-26-2018/mkspecs to /nix/store/snfkc9s61akinw6dcpzyr9ibjkajl6xf-qtwebkit-5.212-alpha-01-26-2018-dev/mkspecs
rmdir: failed to remove '/nix/store/bkmi4wfh1nzwajcjjwg8lahg6cwll14s-qtwebkit-5.212-alpha-01-26-2018': Directory not empty
postPatchMkspecs
cannot build derivation '/nix/store/0v2sxgw6cxcwwjm1ja6pzncad7sbcnv4-python3.7-PyQt-5.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ribx6ifa952gbgzbfw2cmd6m2c3z5m4l-openshot-qt-2.4.2.drv': 4 dependencies couldn't be built
error: build of '/nix/store/ribx6ifa952gbgzbfw2cmd6m2c3z5m4l-openshot-qt-2.4.2.drv' failed
```
