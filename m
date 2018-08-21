From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bowtie2: 2.3.4.1 -> 2.3.4.2
Date: Tue, 21 Aug 2018 17:33:11 +0000
Message-ID: <45263.c414757504@nixpkgs.nixlore.dev>
In-Reply-To: <45263@nixpkgs.nixlore.dev>
References: <45263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45263#issuecomment-414757504
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45263&attempt_id=f85239b7-c8a0-4c0d-be81-13d7bffde6b8)

Attempted: bowtie2

Partial log (click to expand)
```
/nix/store/zbhk0jhc9y8hmbcax9nvddbik3rgsary-bash-4.4-p23/bin/bash: which: command not found
mkdir -p /nix/store/bb2y7cwlz2sqajxn264wvri0wl6dfhmn-bowtie2-2.3.4.2/bin
for file in bowtie2-build-s bowtie2-build-l bowtie2-align-s bowtie2-align-l bowtie2-inspect-s bowtie2-inspect-l bowtie2-inspect bowtie2-build bowtie2 ; do \
        cp -f $file /nix/store/bb2y7cwlz2sqajxn264wvri0wl6dfhmn-bowtie2-2.3.4.2/bin ; \
done
post-installation fixup
/nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip is /nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip
stripping (with command /nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip and flags -S) in /nix/store/bb2y7cwlz2sqajxn264wvri0wl6dfhmn-bowtie2-2.3.4.2/bin
patching script interpreter paths in /nix/store/bb2y7cwlz2sqajxn264wvri0wl6dfhmn-bowtie2-2.3.4.2
/nix/store/bb2y7cwlz2sqajxn264wvri0wl6dfhmn-bowtie2-2.3.4.2
```
