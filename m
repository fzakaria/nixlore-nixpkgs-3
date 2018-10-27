From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: include headers in wireshark.dev, to support building wireshark plugins
Date: Sat, 27 Oct 2018 11:31:28 +0000
Message-ID: <49242.c433612726@nixpkgs.nixlore.dev>
In-Reply-To: <49242@nixpkgs.nixlore.dev>
References: <49242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49242#issuecomment-433612726
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49242&attempt_id=a7fcee88-fa02-4547-940b-ab2ef242bb84)

Attempted: wireshark

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zn6kk1h6q68m9qm4r26dspj1zrflkgm5-wireshark-qt-2.6.4/lib  /nix/store/zn6kk1h6q68m9qm4r26dspj1zrflkgm5-wireshark-qt-2.6.4/bin
patching script interpreter paths in /nix/store/zn6kk1h6q68m9qm4r26dspj1zrflkgm5-wireshark-qt-2.6.4
checking for references to /build in /nix/store/zn6kk1h6q68m9qm4r26dspj1zrflkgm5-wireshark-qt-2.6.4...
shrinking RPATHs of ELF executables and libraries in /nix/store/qq415nm6d1c4iq6xgh3ynbsmhhdnlizn-wireshark-qt-2.6.4-dev
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qq415nm6d1c4iq6xgh3ynbsmhhdnlizn-wireshark-qt-2.6.4-dev/lib
patching script interpreter paths in /nix/store/qq415nm6d1c4iq6xgh3ynbsmhhdnlizn-wireshark-qt-2.6.4-dev
checking for references to /build in /nix/store/qq415nm6d1c4iq6xgh3ynbsmhhdnlizn-wireshark-qt-2.6.4-dev...
postPatchMkspecs
```
