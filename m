From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus: 1.10.24 -> 1.12.6
Date: Sun, 08 Apr 2018 00:53:59 +0000
Message-ID: <38581.c379510156@nixpkgs.nixlore.dev>
In-Reply-To: <38581@nixpkgs.nixlore.dev>
References: <38581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38581#issuecomment-379510156
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38581&attempt_id=d7ee4e10-5d38-42a2-8ebe-f9e4eb93879a)

Attempted: dbus

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/cxq3dd3cjvblcqgmb9a3hibya6jfmja5-dbus-1.12.6-dev/lib
patching script interpreter paths in /nix/store/cxq3dd3cjvblcqgmb9a3hibya6jfmja5-dbus-1.12.6-dev
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jnc1c42fjz9qj3sfka1zzj13w4lz9fw0-dbus-1.12.6-lib/lib
patching script interpreter paths in /nix/store/jnc1c42fjz9qj3sfka1zzj13w4lz9fw0-dbus-1.12.6-lib
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/3addpkq7mhb1rlhdxw8d0l4g3lh0ga9v-dbus-1.12.6-doc
Moving /nix/store/qbl1xx3bvb8gfhds0kcyvkmigl7ms0sr-dbus-1.12.6/bin/dbus-launch to /nix/store/jnc1c42fjz9qj3sfka1zzj13w4lz9fw0-dbus-1.12.6-lib/bin/dbus-launch
rmdir: failed to remove '/nix/store/qbl1xx3bvb8gfhds0kcyvkmigl7ms0sr-dbus-1.12.6/bin': Directory not empty
/nix/store/qbl1xx3bvb8gfhds0kcyvkmigl7ms0sr-dbus-1.12.6
```
