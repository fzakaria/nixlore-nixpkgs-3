From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfinfo: init at 0.7.4
Date: Wed, 14 Nov 2018 18:49:30 +0000
Message-ID: <50357.c438774851@nixpkgs.nixlore.dev>
In-Reply-To: <50357@nixpkgs.nixlore.dev>
References: <50357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50357#issuecomment-438774851
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50357&attempt_id=6437e233-c17b-421a-ae9e-5aab32eab7da)

Attempted: elfinfo

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/id2mvxj9i1h2d8yw3fj0cbi88arsf0l1-elfinfo-0.7.4-bin
shrinking /nix/store/id2mvxj9i1h2d8yw3fj0cbi88arsf0l1-elfinfo-0.7.4-bin/bin/elfinfo
cannot find section .dynamic
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/id2mvxj9i1h2d8yw3fj0cbi88arsf0l1-elfinfo-0.7.4-bin/bin
patching script interpreter paths in /nix/store/id2mvxj9i1h2d8yw3fj0cbi88arsf0l1-elfinfo-0.7.4-bin
checking for references to /build in /nix/store/id2mvxj9i1h2d8yw3fj0cbi88arsf0l1-elfinfo-0.7.4-bin...
cannot find section .dynamic
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/id2mvxj9i1h2d8yw3fj0cbi88arsf0l1-elfinfo-0.7.4-bin
```
