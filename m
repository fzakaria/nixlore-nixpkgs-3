From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdupes: 1.8 -> 1.9
Date: Sat, 13 Jan 2018 04:55:35 +0000
Message-ID: <33806.r88649099@nixpkgs.nixlore.dev>
In-Reply-To: <33806@nixpkgs.nixlore.dev>
References: <33806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33806#pullrequestreview-88649099
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-darwin

```
test -e /nix/store/kxpfsjkdf8bzl8vfcndpjbybq7x6yd4j-jdupes-1.9/bin || mkdir -p /nix/store/kxpfsjkdf8bzl8vfcndpjbybq7x6yd4j-jdupes-1.9/bin
test -e /nix/store/kxpfsjkdf8bzl8vfcndpjbybq7x6yd4j-jdupes-1.9/share/man/man1 || mkdir -p /nix/store/kxpfsjkdf8bzl8vfcndpjbybq7x6yd4j-jdupes-1.9/share/man/man1
install	 -m 0755	jdupes   /nix/store/kxpfsjkdf8bzl8vfcndpjbybq7x6yd4j-jdupes-1.9/bin/jdupes
install	 -m 0644		jdupes.1 /nix/store/kxpfsjkdf8bzl8vfcndpjbybq7x6yd4j-jdupes-1.9/share/man/man1/jdupes.1
post-installation fixup
gzipping man pages under /nix/store/kxpfsjkdf8bzl8vfcndpjbybq7x6yd4j-jdupes-1.9/share/man/
strip is /nix/store/bhfkh37smh9lc5bngdha6zx98k6w6cgd-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/kxpfsjkdf8bzl8vfcndpjbybq7x6yd4j-jdupes-1.9/bin
patching script interpreter paths in /nix/store/kxpfsjkdf8bzl8vfcndpjbybq7x6yd4j-jdupes-1.9
/nix/store/kxpfsjkdf8bzl8vfcndpjbybq7x6yd4j-jdupes-1.9
```
