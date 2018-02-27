From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librelp: 1.2.12 -> 1.2.14
Date: Tue, 27 Feb 2018 06:03:36 +0000
Message-ID: <35802.c368757732@nixpkgs.nixlore.dev>
In-Reply-To: <35802@nixpkgs.nixlore.dev>
References: <35802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35802#issuecomment-368757732
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35802&attempt_id=ef253b7a-5815-41db-baa7-302f3566e16c)

Partial log (click to expand)
```
make[2]: Leaving directory '/build/librelp-1.2.14'
make[1]: Leaving directory '/build/librelp-1.2.14'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mj0bhmmq9cghspfzblkq0kkwxv7rf5ai-librelp-1.2.14
shrinking /nix/store/mj0bhmmq9cghspfzblkq0kkwxv7rf5ai-librelp-1.2.14/lib/librelp.so.0.3.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/mj0bhmmq9cghspfzblkq0kkwxv7rf5ai-librelp-1.2.14/lib
patching script interpreter paths in /nix/store/mj0bhmmq9cghspfzblkq0kkwxv7rf5ai-librelp-1.2.14
checking for references to /build in /nix/store/mj0bhmmq9cghspfzblkq0kkwxv7rf5ai-librelp-1.2.14...
/nix/store/mj0bhmmq9cghspfzblkq0kkwxv7rf5ai-librelp-1.2.14
```
