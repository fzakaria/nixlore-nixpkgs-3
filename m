From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] wireshark: run binary from nix-shell
Date: Wed, 09 May 2018 06:47:47 +0000
Message-ID: <40204.c387637710@nixpkgs.nixlore.dev>
In-Reply-To: <40204@nixpkgs.nixlore.dev>
References: <40204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40204#issuecomment-387637710
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40204&attempt_id=0d9df654-df5c-460a-b23e-02554606c0ea)

Attempted: wireshark

Partial log (click to expand)
```
shrinking /nix/store/69zwx7g46759ybjqcmmyqjhfp06dn18x-wireshark-qt-2.4.6/lib/wireshark/extcap/androiddump
shrinking /nix/store/69zwx7g46759ybjqcmmyqjhfp06dn18x-wireshark-qt-2.4.6/lib/wireshark/extcap/ciscodump
shrinking /nix/store/69zwx7g46759ybjqcmmyqjhfp06dn18x-wireshark-qt-2.4.6/lib/wireshark/extcap/sshdump
gzipping man pages under /nix/store/69zwx7g46759ybjqcmmyqjhfp06dn18x-wireshark-qt-2.4.6/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/69zwx7g46759ybjqcmmyqjhfp06dn18x-wireshark-qt-2.4.6/lib  /nix/store/69zwx7g46759ybjqcmmyqjhfp06dn18x-wireshark-qt-2.4.6/bin
patching script interpreter paths in /nix/store/69zwx7g46759ybjqcmmyqjhfp06dn18x-wireshark-qt-2.4.6
checking for references to /build in /nix/store/69zwx7g46759ybjqcmmyqjhfp06dn18x-wireshark-qt-2.4.6...
postPatchMkspecs
/nix/store/69zwx7g46759ybjqcmmyqjhfp06dn18x-wireshark-qt-2.4.6
```
