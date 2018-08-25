From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iwd: 0.4 -> 0.7
Date: Sat, 25 Aug 2018 12:40:57 +0000
Message-ID: <44890.c415966661@nixpkgs.nixlore.dev>
In-Reply-To: <44890@nixpkgs.nixlore.dev>
References: <44890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44890#issuecomment-415966661
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44890&attempt_id=6d67ed16-904f-4ea9-88d4-23e47c1077cf)

Attempted: iwd

Partial log (click to expand)
```
wrapping `/nix/store/4sh8mbgpdrp1rksm9fjw1wv0qyf8f63z-iwd-0.7/bin/wps-cancel'...
shrinking RPATHs of ELF executables and libraries in /nix/store/4sh8mbgpdrp1rksm9fjw1wv0qyf8f63z-iwd-0.7
shrinking /nix/store/4sh8mbgpdrp1rksm9fjw1wv0qyf8f63z-iwd-0.7/libexec/iwd
shrinking /nix/store/4sh8mbgpdrp1rksm9fjw1wv0qyf8f63z-iwd-0.7/bin/iwmon
shrinking /nix/store/4sh8mbgpdrp1rksm9fjw1wv0qyf8f63z-iwd-0.7/bin/iwctl
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4sh8mbgpdrp1rksm9fjw1wv0qyf8f63z-iwd-0.7/lib  /nix/store/4sh8mbgpdrp1rksm9fjw1wv0qyf8f63z-iwd-0.7/libexec  /nix/store/4sh8mbgpdrp1rksm9fjw1wv0qyf8f63z-iwd-0.7/bin
patching script interpreter paths in /nix/store/4sh8mbgpdrp1rksm9fjw1wv0qyf8f63z-iwd-0.7
checking for references to /build in /nix/store/4sh8mbgpdrp1rksm9fjw1wv0qyf8f63z-iwd-0.7...
/nix/store/4sh8mbgpdrp1rksm9fjw1wv0qyf8f63z-iwd-0.7
```
