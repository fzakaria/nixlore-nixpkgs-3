From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valentina: 0.6.0.0a -> 0.6.1
Date: Thu, 15 Nov 2018 20:06:02 +0000
Message-ID: <50413.c439172722@nixpkgs.nixlore.dev>
In-Reply-To: <50413@nixpkgs.nixlore.dev>
References: <50413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50413#issuecomment-439172722
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50413&attempt_id=2017b3f2-10e7-4d91-ba5e-073c4e141054)

Attempted: valentina

Partial log (click to expand)
```
gzipping man pages under /nix/store/rq9zkk03qbf84a4ylfs0fc69h7gcvdg6-valentina-0.6.1/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rq9zkk03qbf84a4ylfs0fc69h7gcvdg6-valentina-0.6.1/lib64  /nix/store/rq9zkk03qbf84a4ylfs0fc69h7gcvdg6-valentina-0.6.1/bin
patching script interpreter paths in /nix/store/rq9zkk03qbf84a4ylfs0fc69h7gcvdg6-valentina-0.6.1
checking for references to /build in /nix/store/rq9zkk03qbf84a4ylfs0fc69h7gcvdg6-valentina-0.6.1...
moving /nix/store/rq9zkk03qbf84a4ylfs0fc69h7gcvdg6-valentina-0.6.1/lib64/* to /nix/store/rq9zkk03qbf84a4ylfs0fc69h7gcvdg6-valentina-0.6.1/lib
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/rq9zkk03qbf84a4ylfs0fc69h7gcvdg6-valentina-0.6.1
```
