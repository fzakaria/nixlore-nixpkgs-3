From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phrasendrescher: 1.0 -> 1.2.2b
Date: Fri, 09 Mar 2018 16:19:38 +0000
Message-ID: <36661.c371860669@nixpkgs.nixlore.dev>
In-Reply-To: <36661@nixpkgs.nixlore.dev>
References: <36661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36661#issuecomment-371860669
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36661&attempt_id=2912cf1a-77e0-4eb1-8000-decfaa5885cd)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/phrasendrescher-1.2.2b'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0li032ppwbar4sk8q2cbzlc526g9yngj-phrasendrescher-1.2.2b
shrinking /nix/store/0li032ppwbar4sk8q2cbzlc526g9yngj-phrasendrescher-1.2.2b/bin/pd
gzipping man pages under /nix/store/0li032ppwbar4sk8q2cbzlc526g9yngj-phrasendrescher-1.2.2b/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0li032ppwbar4sk8q2cbzlc526g9yngj-phrasendrescher-1.2.2b/bin
patching script interpreter paths in /nix/store/0li032ppwbar4sk8q2cbzlc526g9yngj-phrasendrescher-1.2.2b
checking for references to /build in /nix/store/0li032ppwbar4sk8q2cbzlc526g9yngj-phrasendrescher-1.2.2b...
/nix/store/0li032ppwbar4sk8q2cbzlc526g9yngj-phrasendrescher-1.2.2b
```
