From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frostwire: 6.4.5 -> 6.6.3
Date: Tue, 27 Feb 2018 03:18:19 +0000
Message-ID: <35714.c368733660@nixpkgs.nixlore.dev>
In-Reply-To: <35714@nixpkgs.nixlore.dev>
References: <35714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35714#issuecomment-368733660
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35714&attempt_id=a1b592a7-40ee-4538-af69-eeaba5d480ed)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l6k2351xlmxbpp4mvwva4zr696hkrmid-frostwire-6.6.3
shrinking /nix/store/l6k2351xlmxbpp4mvwva4zr696hkrmid-frostwire-6.6.3/share/java/libjlibtorrentx86.so
shrinking /nix/store/l6k2351xlmxbpp4mvwva4zr696hkrmid-frostwire-6.6.3/share/java/libjlibtorrent.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/l6k2351xlmxbpp4mvwva4zr696hkrmid-frostwire-6.6.3/bin 
patching script interpreter paths in /nix/store/l6k2351xlmxbpp4mvwva4zr696hkrmid-frostwire-6.6.3
/nix/store/l6k2351xlmxbpp4mvwva4zr696hkrmid-frostwire-6.6.3/share/java/frostwire: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-frostwire-6.6.3.drv-0 in /nix/store/l6k2351xlmxbpp4mvwva4zr696hkrmid-frostwire-6.6.3...
/nix/store/l6k2351xlmxbpp4mvwva4zr696hkrmid-frostwire-6.6.3
```
