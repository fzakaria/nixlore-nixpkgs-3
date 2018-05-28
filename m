From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: 2.4.6 -> 2.4.7
Date: Mon, 28 May 2018 13:20:45 +0000
Message-ID: <41175.c392525412@nixpkgs.nixlore.dev>
In-Reply-To: <41175@nixpkgs.nixlore.dev>
References: <41175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41175#issuecomment-392525412
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41175&attempt_id=a9ad61f4-1b2c-48bb-b658-2e9f79207391)

Attempted: wireshark

Partial log (click to expand)
```
shrinking /nix/store/fn9izn6cw83h676v41sbjrjcxddrzfnc-wireshark-qt-2.4.7/lib/libwscodecs.so.1.1.0
shrinking /nix/store/fn9izn6cw83h676v41sbjrjcxddrzfnc-wireshark-qt-2.4.7/lib/libwireshark.so.10.1.7
shrinking /nix/store/fn9izn6cw83h676v41sbjrjcxddrzfnc-wireshark-qt-2.4.7/lib/libwiretap.so.7.0.7
shrinking /nix/store/fn9izn6cw83h676v41sbjrjcxddrzfnc-wireshark-qt-2.4.7/lib/libwsutil.so.8.0.0
gzipping man pages under /nix/store/fn9izn6cw83h676v41sbjrjcxddrzfnc-wireshark-qt-2.4.7/share/man/
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fn9izn6cw83h676v41sbjrjcxddrzfnc-wireshark-qt-2.4.7/lib  /nix/store/fn9izn6cw83h676v41sbjrjcxddrzfnc-wireshark-qt-2.4.7/bin
patching script interpreter paths in /nix/store/fn9izn6cw83h676v41sbjrjcxddrzfnc-wireshark-qt-2.4.7
checking for references to /build in /nix/store/fn9izn6cw83h676v41sbjrjcxddrzfnc-wireshark-qt-2.4.7...
postPatchMkspecs
```
