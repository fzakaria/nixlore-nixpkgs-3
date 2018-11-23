From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enable musl support for ebtables
Date: Fri, 23 Nov 2018 10:11:21 +0000
Message-ID: <50242.c441200607@nixpkgs.nixlore.dev>
In-Reply-To: <50242@nixpkgs.nixlore.dev>
References: <50242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50242#issuecomment-441200607
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50242&attempt_id=0de47317-edd3-4668-aac0-17e059c0237c)

Attempted: pkgsCross.aarch64-multiplatform.ebtables

Partial log (click to expand)
```
shrinking /nix/store/5sjcwnqay721p0cjd38ai62lh9vf9kj7-ebtables-2.0.10-4/lib/libebt_802_3.so
shrinking /nix/store/5sjcwnqay721p0cjd38ai62lh9vf9kj7-ebtables-2.0.10-4/sbin/ebtables-restore
shrinking /nix/store/5sjcwnqay721p0cjd38ai62lh9vf9kj7-ebtables-2.0.10-4/sbin/ebtables
gzipping man pages under /nix/store/5sjcwnqay721p0cjd38ai62lh9vf9kj7-ebtables-2.0.10-4/share/man/
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5sjcwnqay721p0cjd38ai62lh9vf9kj7-ebtables-2.0.10-4/lib  /nix/store/5sjcwnqay721p0cjd38ai62lh9vf9kj7-ebtables-2.0.10-4/sbin
patching script interpreter paths in /nix/store/5sjcwnqay721p0cjd38ai62lh9vf9kj7-ebtables-2.0.10-4
checking for references to /build in /nix/store/5sjcwnqay721p0cjd38ai62lh9vf9kj7-ebtables-2.0.10-4...
moving /nix/store/5sjcwnqay721p0cjd38ai62lh9vf9kj7-ebtables-2.0.10-4/sbin/* to /nix/store/5sjcwnqay721p0cjd38ai62lh9vf9kj7-ebtables-2.0.10-4/bin
/nix/store/5sjcwnqay721p0cjd38ai62lh9vf9kj7-ebtables-2.0.10-4
```
