From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: Add Darwin support
Date: Thu, 01 Mar 2018 15:10:52 +0000
Message-ID: <36162.c369622179@nixpkgs.nixlore.dev>
In-Reply-To: <36162@nixpkgs.nixlore.dev>
References: <36162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36162#issuecomment-369622179
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36162&attempt_id=1120c785-d5ec-400b-82b9-fc2a51d14fdb)

Partial log (click to expand)
```
shrinking /nix/store/n6x446sn4fmy4chf55flrv1xdy0g0rj4-wireshark-qt-2.4.4/bin/tfshark
shrinking /nix/store/n6x446sn4fmy4chf55flrv1xdy0g0rj4-wireshark-qt-2.4.4/bin/tshark
shrinking /nix/store/n6x446sn4fmy4chf55flrv1xdy0g0rj4-wireshark-qt-2.4.4/bin/wireshark
gzipping man pages under /nix/store/n6x446sn4fmy4chf55flrv1xdy0g0rj4-wireshark-qt-2.4.4/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/n6x446sn4fmy4chf55flrv1xdy0g0rj4-wireshark-qt-2.4.4/lib  /nix/store/n6x446sn4fmy4chf55flrv1xdy0g0rj4-wireshark-qt-2.4.4/bin
patching script interpreter paths in /nix/store/n6x446sn4fmy4chf55flrv1xdy0g0rj4-wireshark-qt-2.4.4
checking for references to /build in /nix/store/n6x446sn4fmy4chf55flrv1xdy0g0rj4-wireshark-qt-2.4.4...
postPatchMkspecs
/nix/store/n6x446sn4fmy4chf55flrv1xdy0g0rj4-wireshark-qt-2.4.4
```
