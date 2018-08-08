From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-viewer: 6.0 -> 7.0
Date: Wed, 08 Aug 2018 04:48:45 +0000
Message-ID: <44666.c411284096@nixpkgs.nixlore.dev>
In-Reply-To: <44666@nixpkgs.nixlore.dev>
References: <44666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44666#issuecomment-411284096
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44666&attempt_id=8fc74c92-a875-41d8-9795-c6e8fe9f6376)

Attempted: virt-viewer

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7a38sik8lfqq4d0lnv2pyv8jdkrky4k6-virt-viewer-7.0
shrinking /nix/store/7a38sik8lfqq4d0lnv2pyv8jdkrky4k6-virt-viewer-7.0/bin/.virt-viewer-wrapped
shrinking /nix/store/7a38sik8lfqq4d0lnv2pyv8jdkrky4k6-virt-viewer-7.0/bin/.remote-viewer-wrapped
gzipping man pages under /nix/store/7a38sik8lfqq4d0lnv2pyv8jdkrky4k6-virt-viewer-7.0/share/man/
/nix/store/7a38sik8lfqq4d0lnv2pyv8jdkrky4k6-virt-viewer-7.0
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7a38sik8lfqq4d0lnv2pyv8jdkrky4k6-virt-viewer-7.0/bin
patching script interpreter paths in /nix/store/7a38sik8lfqq4d0lnv2pyv8jdkrky4k6-virt-viewer-7.0
checking for references to /build in /nix/store/7a38sik8lfqq4d0lnv2pyv8jdkrky4k6-virt-viewer-7.0...
```
