From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: 0.174 -> 0.175
Date: Wed, 21 Nov 2018 23:22:29 +0000
Message-ID: <50797.c440847515@nixpkgs.nixlore.dev>
In-Reply-To: <50797@nixpkgs.nixlore.dev>
References: <50797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50797#issuecomment-440847515
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50797&attempt_id=826b66ad-8a45-4489-adaf-826d45e8aaf7)

Attempted: rpm

Partial log (click to expand)
```
strip is /nix/store/j13c9z0z495wxdc97if8z451x53m1j25-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vaf5qczqwxs3crihn1fa99z9c6wvc7qs-rpm-4.14.2.1-dev/lib
patching script interpreter paths in /nix/store/vaf5qczqwxs3crihn1fa99z9c6wvc7qs-rpm-4.14.2.1-dev
checking for references to /build/ in /nix/store/vaf5qczqwxs3crihn1fa99z9c6wvc7qs-rpm-4.14.2.1-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/qsnmjvnfqy82z1vd0a90x5pap0smhfsi-rpm-4.14.2.1-man
gzipping man pages under /nix/store/qsnmjvnfqy82z1vd0a90x5pap0smhfsi-rpm-4.14.2.1-man/share/man/
strip is /nix/store/j13c9z0z495wxdc97if8z451x53m1j25-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/qsnmjvnfqy82z1vd0a90x5pap0smhfsi-rpm-4.14.2.1-man
checking for references to /build/ in /nix/store/qsnmjvnfqy82z1vd0a90x5pap0smhfsi-rpm-4.14.2.1-man...
/nix/store/2ngcfvgi7pwfy1wg5p2j8d49w64qzfid-rpm-4.14.2.1
```
