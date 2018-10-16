From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] googler: 3.7 -> 3.7.1
Date: Tue, 16 Oct 2018 04:28:55 +0000
Message-ID: <48508.c430096873@nixpkgs.nixlore.dev>
In-Reply-To: <48508@nixpkgs.nixlore.dev>
References: <48508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48508#issuecomment-430096873
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48508&attempt_id=c11a8fef-7f67-4ba3-aead-3ee47ca1e9a1)

Attempted: googler

Partial log (click to expand)
```
rm -f googler.1.gz
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0mwsss03hym6ii36fq82lislz00cl8p0-googler-3.7.1
gzipping man pages under /nix/store/0mwsss03hym6ii36fq82lislz00cl8p0-googler-3.7.1/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0mwsss03hym6ii36fq82lislz00cl8p0-googler-3.7.1/bin
patching script interpreter paths in /nix/store/0mwsss03hym6ii36fq82lislz00cl8p0-googler-3.7.1
/nix/store/0mwsss03hym6ii36fq82lislz00cl8p0-googler-3.7.1/bin/googler: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/bndavpczvnb9mmmg8by731a3mgcz3w9g-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/0mwsss03hym6ii36fq82lislz00cl8p0-googler-3.7.1...
/nix/store/0mwsss03hym6ii36fq82lislz00cl8p0-googler-3.7.1
```
