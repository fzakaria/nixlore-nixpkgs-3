From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ii: 1.7 -> 1.8
Date: Tue, 27 Feb 2018 03:35:58 +0000
Message-ID: <35719.c368736458@nixpkgs.nixlore.dev>
In-Reply-To: <35719@nixpkgs.nixlore.dev>
References: <35719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35719#issuecomment-368736458
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35719&attempt_id=67aeb9b7-0631-4f23-b4c2-629d209eb576)

Partial log (click to expand)
```
chmod 644 /nix/store/4ml6hcsv9k8gshqc461w2vvfpq3j9lh4-ii-1.8/share/man/man1/ii.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4ml6hcsv9k8gshqc461w2vvfpq3j9lh4-ii-1.8
shrinking /nix/store/4ml6hcsv9k8gshqc461w2vvfpq3j9lh4-ii-1.8/bin/ii
gzipping man pages under /nix/store/4ml6hcsv9k8gshqc461w2vvfpq3j9lh4-ii-1.8/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4ml6hcsv9k8gshqc461w2vvfpq3j9lh4-ii-1.8/bin 
patching script interpreter paths in /nix/store/4ml6hcsv9k8gshqc461w2vvfpq3j9lh4-ii-1.8
checking for references to /tmp/nix-build-ii-1.8.drv-0 in /nix/store/4ml6hcsv9k8gshqc461w2vvfpq3j9lh4-ii-1.8...
/nix/store/4ml6hcsv9k8gshqc461w2vvfpq3j9lh4-ii-1.8
```
