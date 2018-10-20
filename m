From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pokerth: 1.1.1 -> 1.1.2, refactor, Qt 5
Date: Sat, 20 Oct 2018 09:11:16 +0000
Message-ID: <46920.c431563624@nixpkgs.nixlore.dev>
In-Reply-To: <46920@nixpkgs.nixlore.dev>
References: <46920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46920#issuecomment-431563624
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46920&attempt_id=a035bfa6-d82b-403c-b181-eabf9c1b9b3b)

Attempted: pokerth, pokerth-server

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ghm5cdrpwagyv2fpvqdhfr1f1pp6pcbw-pokerth-client-1.1.2
shrinking /nix/store/ghm5cdrpwagyv2fpvqdhfr1f1pp6pcbw-pokerth-client-1.1.2/bin/pokerth
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ghm5cdrpwagyv2fpvqdhfr1f1pp6pcbw-pokerth-client-1.1.2/bin
patching script interpreter paths in /nix/store/ghm5cdrpwagyv2fpvqdhfr1f1pp6pcbw-pokerth-client-1.1.2
checking for references to /build in /nix/store/ghm5cdrpwagyv2fpvqdhfr1f1pp6pcbw-pokerth-client-1.1.2...
postPatchMkspecs
postPatchMkspecs
/nix/store/ghm5cdrpwagyv2fpvqdhfr1f1pp6pcbw-pokerth-client-1.1.2
/nix/store/klsjjg9dm3zfh5sp8ksi37x1nvggjnfn-pokerth-server-1.1.2
```
