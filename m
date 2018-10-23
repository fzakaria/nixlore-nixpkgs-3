From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urh: 2.3.0 -> 2.4.0
Date: Tue, 23 Oct 2018 09:36:28 +0000
Message-ID: <48865.c432173779@nixpkgs.nixlore.dev>
In-Reply-To: <48865@nixpkgs.nixlore.dev>
References: <48865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48865#issuecomment-432173779
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48865&attempt_id=35fdace1-b948-425c-86d7-2209ff6afce1)

Attempted: urh

Partial log (click to expand)
```
shrinking /nix/store/hckfi0vknfmiqvvh4r5qvqhw7j91ap0g-urh-2.4.0/lib/python3.6/site-packages/urh/dev/native/lib/hackrf.cpython-36m-aarch64-linux-gnu.so
shrinking /nix/store/hckfi0vknfmiqvvh4r5qvqhw7j91ap0g-urh-2.4.0/lib/python3.6/site-packages/urh/dev/native/lib/rtlsdr.cpython-36m-aarch64-linux-gnu.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hckfi0vknfmiqvvh4r5qvqhw7j91ap0g-urh-2.4.0/lib  /nix/store/hckfi0vknfmiqvvh4r5qvqhw7j91ap0g-urh-2.4.0/bin
patching script interpreter paths in /nix/store/hckfi0vknfmiqvvh4r5qvqhw7j91ap0g-urh-2.4.0
checking for references to /build in /nix/store/hckfi0vknfmiqvvh4r5qvqhw7j91ap0g-urh-2.4.0...
wrapping `/nix/store/hckfi0vknfmiqvvh4r5qvqhw7j91ap0g-urh-2.4.0/bin/urh_cli'...
wrapping `/nix/store/hckfi0vknfmiqvvh4r5qvqhw7j91ap0g-urh-2.4.0/bin/urh'...
postPatchMkspecs
/nix/store/hckfi0vknfmiqvvh4r5qvqhw7j91ap0g-urh-2.4.0
```
