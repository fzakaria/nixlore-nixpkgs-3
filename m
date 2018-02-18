From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watchexec: init at 1.8.6
Date: Sun, 18 Feb 2018 13:59:05 +0000
Message-ID: <35103.c366518049@nixpkgs.nixlore.dev>
In-Reply-To: <35103@nixpkgs.nixlore.dev>
References: <35103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35103#issuecomment-366518049
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35103&attempt_id=06f1ad34-184b-4e60-94a4-9cba45420077)

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/examples'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lgq5l03f5zjsd53pjil7pmip8ff2z5b5-watchexec-1.8.6
shrinking /nix/store/lgq5l03f5zjsd53pjil7pmip8ff2z5b5-watchexec-1.8.6/bin/watchexec
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/lgq5l03f5zjsd53pjil7pmip8ff2z5b5-watchexec-1.8.6/bin 
patching script interpreter paths in /nix/store/lgq5l03f5zjsd53pjil7pmip8ff2z5b5-watchexec-1.8.6
checking for references to /tmp/nix-build-watchexec-1.8.6.drv-0 in /nix/store/lgq5l03f5zjsd53pjil7pmip8ff2z5b5-watchexec-1.8.6...
/nix/store/lgq5l03f5zjsd53pjil7pmip8ff2z5b5-watchexec-1.8.6
```
