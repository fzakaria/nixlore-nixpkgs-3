From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moe: fix build w/libc++ using touchup from mailing list
Date: Wed, 24 Jan 2018 20:52:21 +0000
Message-ID: <34206.r91326252@nixpkgs.nixlore.dev>
In-Reply-To: <34206@nixpkgs.nixlore.dev>
References: <34206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34206#pullrequestreview-91326252
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-linux

```
install -m 644 ./doc/moe.1 "/nix/store/ai3c4pgkxqibv7ipsvfnhivzljc41cyg-moe-1.9/share/man/man1/moe.1"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ai3c4pgkxqibv7ipsvfnhivzljc41cyg-moe-1.9
shrinking /nix/store/ai3c4pgkxqibv7ipsvfnhivzljc41cyg-moe-1.9/bin/moe
gzipping man pages under /nix/store/ai3c4pgkxqibv7ipsvfnhivzljc41cyg-moe-1.9/share/man/
strip is /nix/store/mdyy001q67hiks0g24ra53z7ckm4jfr4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ai3c4pgkxqibv7ipsvfnhivzljc41cyg-moe-1.9/bin 
patching script interpreter paths in /nix/store/ai3c4pgkxqibv7ipsvfnhivzljc41cyg-moe-1.9
checking for references to /tmp/nix-build-moe-1.9.drv-0 in /nix/store/ai3c4pgkxqibv7ipsvfnhivzljc41cyg-moe-1.9...
/nix/store/ai3c4pgkxqibv7ipsvfnhivzljc41cyg-moe-1.9
```
