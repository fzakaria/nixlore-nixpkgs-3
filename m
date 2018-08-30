From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: 2.6.2 -> 2.6.3
Date: Thu, 30 Aug 2018 17:32:07 +0000
Message-ID: <45796.c417402663@nixpkgs.nixlore.dev>
In-Reply-To: <45796@nixpkgs.nixlore.dev>
References: <45796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45796#issuecomment-417402663
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45796&attempt_id=03c9eebb-768c-4a15-bdd7-c679da569fee)

Attempted: wireshark

Partial log (click to expand)
```
shrinking /nix/store/hkabpqz02qxpg7y63l9q6idsbyzr811m-wireshark-qt-2.6.3/bin/sharkd
shrinking /nix/store/hkabpqz02qxpg7y63l9q6idsbyzr811m-wireshark-qt-2.6.3/bin/rawshark
shrinking /nix/store/hkabpqz02qxpg7y63l9q6idsbyzr811m-wireshark-qt-2.6.3/bin/tshark
gzipping man pages under /nix/store/hkabpqz02qxpg7y63l9q6idsbyzr811m-wireshark-qt-2.6.3/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hkabpqz02qxpg7y63l9q6idsbyzr811m-wireshark-qt-2.6.3/lib  /nix/store/hkabpqz02qxpg7y63l9q6idsbyzr811m-wireshark-qt-2.6.3/bin
patching script interpreter paths in /nix/store/hkabpqz02qxpg7y63l9q6idsbyzr811m-wireshark-qt-2.6.3
checking for references to /build in /nix/store/hkabpqz02qxpg7y63l9q6idsbyzr811m-wireshark-qt-2.6.3...
postPatchMkspecs
/nix/store/hkabpqz02qxpg7y63l9q6idsbyzr811m-wireshark-qt-2.6.3
```
