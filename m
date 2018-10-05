From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sec: 2.8.0 -> 2.8.1
Date: Fri, 05 Oct 2018 13:31:49 +0000
Message-ID: <47857.c427366993@nixpkgs.nixlore.dev>
In-Reply-To: <47857@nixpkgs.nixlore.dev>
References: <47857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47857#issuecomment-427366993
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47857&attempt_id=ac6203e7-4c86-4eac-9fe6-ecfaaec03b04)

Attempted: sec

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5f81gkp0y41a8rva6l6hsbdnqphc53jf-sec-2.8.1
gzipping man pages under /nix/store/5f81gkp0y41a8rva6l6hsbdnqphc53jf-sec-2.8.1/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5f81gkp0y41a8rva6l6hsbdnqphc53jf-sec-2.8.1/bin
patching script interpreter paths in /nix/store/5f81gkp0y41a8rva6l6hsbdnqphc53jf-sec-2.8.1
/nix/store/5f81gkp0y41a8rva6l6hsbdnqphc53jf-sec-2.8.1/bin/sec: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/hjn5kq7yq18z31ajq7lfd6imjwz21lh6-perl-5.28.0/bin/perl -w"
checking for references to /build in /nix/store/5f81gkp0y41a8rva6l6hsbdnqphc53jf-sec-2.8.1...
/nix/store/5f81gkp0y41a8rva6l6hsbdnqphc53jf-sec-2.8.1
```
