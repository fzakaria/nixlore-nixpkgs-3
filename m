From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pioneers: 0.12.3 -> 15.4
Date: Wed, 28 Feb 2018 12:31:30 +0000
Message-ID: <35967.c369225218@nixpkgs.nixlore.dev>
In-Reply-To: <35967@nixpkgs.nixlore.dev>
References: <35967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35967#issuecomment-369225218
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35967&attempt_id=01a868b3-de51-44e4-ae31-0f3fdfe0df24)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/lwnjfzrpp32wd388zmlmd5869fym164s-pioneers-15.4
shrinking /nix/store/lwnjfzrpp32wd388zmlmd5869fym164s-pioneers-15.4/bin/pioneers-metaserver
shrinking /nix/store/lwnjfzrpp32wd388zmlmd5869fym164s-pioneers-15.4/bin/pioneers-server-console
shrinking /nix/store/lwnjfzrpp32wd388zmlmd5869fym164s-pioneers-15.4/bin/pioneersai
gzipping man pages under /nix/store/lwnjfzrpp32wd388zmlmd5869fym164s-pioneers-15.4/share/man/
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/lwnjfzrpp32wd388zmlmd5869fym164s-pioneers-15.4/bin
patching script interpreter paths in /nix/store/lwnjfzrpp32wd388zmlmd5869fym164s-pioneers-15.4
checking for references to /build in /nix/store/lwnjfzrpp32wd388zmlmd5869fym164s-pioneers-15.4...
/nix/store/lwnjfzrpp32wd388zmlmd5869fym164s-pioneers-15.4
```
