From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsclite: fix darwin build
Date: Fri, 05 Jan 2018 23:20:33 +0000
Message-ID: <33441.r87049506@nixpkgs.nixlore.dev>
In-Reply-To: <33441@nixpkgs.nixlore.dev>
References: <33441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33441#pullrequestreview-87049506
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-darwin

```
post-installation fixup
gzipping man pages under /nix/store/d40llfw1iyy9hp2iqrp2k55623am8x6s-pcsclite-1.8.23/share/man/
strip is /nix/store/bhfkh37smh9lc5bngdha6zx98k6w6cgd-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/d40llfw1iyy9hp2iqrp2k55623am8x6s-pcsclite-1.8.23/lib  /nix/store/d40llfw1iyy9hp2iqrp2k55623am8x6s-pcsclite-1.8.23/bin  /nix/store/d40llfw1iyy9hp2iqrp2k55623am8x6s-pcsclite-1.8.23/sbin 
patching script interpreter paths in /nix/store/d40llfw1iyy9hp2iqrp2k55623am8x6s-pcsclite-1.8.23
/nix/store/d40llfw1iyy9hp2iqrp2k55623am8x6s-pcsclite-1.8.23/bin/pcsc-spy: interpreter directive changed from " /usr/bin/python" to "/nix/store/5n10bbmwk113qavzaynjfn5nykrvxh7n-python-2.7.14/bin/python"
moving /nix/store/d40llfw1iyy9hp2iqrp2k55623am8x6s-pcsclite-1.8.23/sbin/* to /nix/store/d40llfw1iyy9hp2iqrp2k55623am8x6s-pcsclite-1.8.23/bin
/nix/store/d40llfw1iyy9hp2iqrp2k55623am8x6s-pcsclite-1.8.23/lib/libpcsclite.1.dylib: fixing dylib
/nix/store/d40llfw1iyy9hp2iqrp2k55623am8x6s-pcsclite-1.8.23/lib/libpcscspy.0.dylib: fixing dylib
/nix/store/d40llfw1iyy9hp2iqrp2k55623am8x6s-pcsclite-1.8.23
```
