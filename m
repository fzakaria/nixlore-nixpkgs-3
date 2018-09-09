From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyre: 0.9.0 -> 0.11.0
Date: Sun, 09 Sep 2018 13:40:29 +0000
Message-ID: <46393.c419716729@nixpkgs.nixlore.dev>
In-Reply-To: <46393@nixpkgs.nixlore.dev>
References: <46393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46393#issuecomment-419716729
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46393&attempt_id=bbf2fad1-d548-421f-b45c-e6a61db65712)

Attempted: pyre

Partial log (click to expand)
```
Successfully installed pyre-check-0.0.11
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z5hh13wv8hrlpa8zlvhnrj6hia7llkcw-pyre-check-0.0.11
shrinking /nix/store/z5hh13wv8hrlpa8zlvhnrj6hia7llkcw-pyre-check-0.0.11/bin/pyre.bin
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z5hh13wv8hrlpa8zlvhnrj6hia7llkcw-pyre-check-0.0.11/lib  /nix/store/z5hh13wv8hrlpa8zlvhnrj6hia7llkcw-pyre-check-0.0.11/bin
patching script interpreter paths in /nix/store/z5hh13wv8hrlpa8zlvhnrj6hia7llkcw-pyre-check-0.0.11
checking for references to /build in /nix/store/z5hh13wv8hrlpa8zlvhnrj6hia7llkcw-pyre-check-0.0.11...
wrapping `/nix/store/z5hh13wv8hrlpa8zlvhnrj6hia7llkcw-pyre-check-0.0.11/bin/pyre'...
```
