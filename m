From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pcsclite: fix URL for debian move to gitlab
Date: Sat, 09 Jun 2018 15:42:54 +0000
Message-ID: <41759.c395978690@nixpkgs.nixlore.dev>
In-Reply-To: <41759@nixpkgs.nixlore.dev>
References: <41759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41759#issuecomment-395978690
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41759&attempt_id=8709c0ef-fd48-4344-ba7b-e69a119a69c6)

Attempted: pcsclite

Partial log (click to expand)
```
shrinking /nix/store/jcygys5p4swmrl4dijpiaba8a21ag0rv-pcsclite-1.8.23/lib/libpcsclite.so.1.0.0
shrinking /nix/store/jcygys5p4swmrl4dijpiaba8a21ag0rv-pcsclite-1.8.23/lib/libpcscspy.so.0.0.0
gzipping man pages under /nix/store/jcygys5p4swmrl4dijpiaba8a21ag0rv-pcsclite-1.8.23/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jcygys5p4swmrl4dijpiaba8a21ag0rv-pcsclite-1.8.23/lib  /nix/store/jcygys5p4swmrl4dijpiaba8a21ag0rv-pcsclite-1.8.23/bin  /nix/store/jcygys5p4swmrl4dijpiaba8a21ag0rv-pcsclite-1.8.23/sbin
patching script interpreter paths in /nix/store/jcygys5p4swmrl4dijpiaba8a21ag0rv-pcsclite-1.8.23
/nix/store/jcygys5p4swmrl4dijpiaba8a21ag0rv-pcsclite-1.8.23/bin/pcsc-spy: interpreter directive changed from " /usr/bin/python" to "/nix/store/6ch63swg8h4vdpgm8005rbclh93imxn5-python-2.7.15/bin/python"
checking for references to /build in /nix/store/jcygys5p4swmrl4dijpiaba8a21ag0rv-pcsclite-1.8.23...
moving /nix/store/jcygys5p4swmrl4dijpiaba8a21ag0rv-pcsclite-1.8.23/sbin/* to /nix/store/jcygys5p4swmrl4dijpiaba8a21ag0rv-pcsclite-1.8.23/bin
/nix/store/jcygys5p4swmrl4dijpiaba8a21ag0rv-pcsclite-1.8.23
```
