From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleepyhead: init at 1.0.0-beta
Date: Thu, 19 Apr 2018 13:56:14 +0000
Message-ID: <38656.c382745467@nixpkgs.nixlore.dev>
In-Reply-To: <38656@nixpkgs.nixlore.dev>
References: <38656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38656#issuecomment-382745467
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38656&attempt_id=2f4d475d-f0c8-4f16-a338-5328ed4e51af)

Attempted: sleepyhead

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a93imifwcrz114c521ax9amq5nsp51v5-sleepyhead-1.0.0-beta-git
shrinking /nix/store/a93imifwcrz114c521ax9amq5nsp51v5-sleepyhead-1.0.0-beta-git/bin/SleepyHead
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a93imifwcrz114c521ax9amq5nsp51v5-sleepyhead-1.0.0-beta-git/bin
patching script interpreter paths in /nix/store/a93imifwcrz114c521ax9amq5nsp51v5-sleepyhead-1.0.0-beta-git
checking for references to /build in /nix/store/a93imifwcrz114c521ax9amq5nsp51v5-sleepyhead-1.0.0-beta-git...
postPatchMkspecs
postPatchMkspecs
/nix/store/a93imifwcrz114c521ax9amq5nsp51v5-sleepyhead-1.0.0-beta-git
```
