From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nnn: 1.6 -> 1.7
Date: Wed, 28 Feb 2018 03:49:25 +0000
Message-ID: <35903.c369112618@nixpkgs.nixlore.dev>
In-Reply-To: <35903@nixpkgs.nixlore.dev>
References: <35903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35903#issuecomment-369112618
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35903&attempt_id=68c582f6-2483-41b6-96e3-0e362abe232c)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/438g1v5kykg4iw7sxz8jkgzm63mhh0kr-nnn-1.7
shrinking /nix/store/438g1v5kykg4iw7sxz8jkgzm63mhh0kr-nnn-1.7/bin/nnn
gzipping man pages under /nix/store/438g1v5kykg4iw7sxz8jkgzm63mhh0kr-nnn-1.7/share/man/
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/438g1v5kykg4iw7sxz8jkgzm63mhh0kr-nnn-1.7/bin
patching script interpreter paths in /nix/store/438g1v5kykg4iw7sxz8jkgzm63mhh0kr-nnn-1.7
/nix/store/438g1v5kykg4iw7sxz8jkgzm63mhh0kr-nnn-1.7/bin/nlay: interpreter directive changed from "/bin/bash" to "/nix/store/xb5jmm0qvf472sa1v2s4aqakfr7lrw33-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/438g1v5kykg4iw7sxz8jkgzm63mhh0kr-nnn-1.7...
/nix/store/438g1v5kykg4iw7sxz8jkgzm63mhh0kr-nnn-1.7
```
