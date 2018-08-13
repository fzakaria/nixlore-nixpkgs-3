From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qradiolink: init at 0.5.0
Date: Mon, 13 Aug 2018 23:52:12 +0000
Message-ID: <44954.c412704647@nixpkgs.nixlore.dev>
In-Reply-To: <44954@nixpkgs.nixlore.dev>
References: <44954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44954#issuecomment-412704647
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44954&attempt_id=2dc31790-1bee-4b9f-aeed-b177b4b532e3)

Attempted: qradiolink

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i6k4508mi4mnx3dzn43pfvjrfgzbxl6p-qradiolink-0.5.0
shrinking /nix/store/i6k4508mi4mnx3dzn43pfvjrfgzbxl6p-qradiolink-0.5.0/bin/qradiolink
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i6k4508mi4mnx3dzn43pfvjrfgzbxl6p-qradiolink-0.5.0/bin
patching script interpreter paths in /nix/store/i6k4508mi4mnx3dzn43pfvjrfgzbxl6p-qradiolink-0.5.0
checking for references to /build in /nix/store/i6k4508mi4mnx3dzn43pfvjrfgzbxl6p-qradiolink-0.5.0...
/nix/store/i6k4508mi4mnx3dzn43pfvjrfgzbxl6p-qradiolink-0.5.0
```
