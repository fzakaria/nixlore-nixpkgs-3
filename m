From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rednotebook: 2.6.1 -> 2.8
Date: Sun, 18 Nov 2018 11:32:30 +0000
Message-ID: <50574.c439685861@nixpkgs.nixlore.dev>
In-Reply-To: <50574@nixpkgs.nixlore.dev>
References: <50574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50574#issuecomment-439685861
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50574&attempt_id=a5ae6708-62f9-4b03-9771-3e6efb12bc82)

Attempted: rednotebook

Partial log (click to expand)
```
/build/source
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a735dlsk5md640i5ibhqmwg8qk0ga8sn-rednotebook-2.8
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a735dlsk5md640i5ibhqmwg8qk0ga8sn-rednotebook-2.8/lib  /nix/store/a735dlsk5md640i5ibhqmwg8qk0ga8sn-rednotebook-2.8/bin
patching script interpreter paths in /nix/store/a735dlsk5md640i5ibhqmwg8qk0ga8sn-rednotebook-2.8
checking for references to /build in /nix/store/a735dlsk5md640i5ibhqmwg8qk0ga8sn-rednotebook-2.8...
wrapping `/nix/store/a735dlsk5md640i5ibhqmwg8qk0ga8sn-rednotebook-2.8/bin/rednotebook'...
```
