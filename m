From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caf: 0.15.7 -> 0.16.0
Date: Tue, 16 Oct 2018 12:21:29 +0000
Message-ID: <48554.c430216008@nixpkgs.nixlore.dev>
In-Reply-To: <48554@nixpkgs.nixlore.dev>
References: <48554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48554#issuecomment-430216008
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48554&attempt_id=fecbf552-5a65-4250-b243-fb597c0b22e1)

Attempted: caf

Partial log (click to expand)
```
-- Installing: /nix/store/dicygvla9w9vzq649f2s3wravv0wjvyp-actor-framework-0.16.0/share/caf/tools/caf-run.cpp
-- Installing: /nix/store/dicygvla9w9vzq649f2s3wravv0wjvyp-actor-framework-0.16.0/share/caf/tools/caf-vec.cpp
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dicygvla9w9vzq649f2s3wravv0wjvyp-actor-framework-0.16.0
shrinking /nix/store/dicygvla9w9vzq649f2s3wravv0wjvyp-actor-framework-0.16.0/lib/libcaf_core.so.0.16.0
shrinking /nix/store/dicygvla9w9vzq649f2s3wravv0wjvyp-actor-framework-0.16.0/lib/libcaf_io.so.0.16.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dicygvla9w9vzq649f2s3wravv0wjvyp-actor-framework-0.16.0/lib
patching script interpreter paths in /nix/store/dicygvla9w9vzq649f2s3wravv0wjvyp-actor-framework-0.16.0
checking for references to /build in /nix/store/dicygvla9w9vzq649f2s3wravv0wjvyp-actor-framework-0.16.0...
```
