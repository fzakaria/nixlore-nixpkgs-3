From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joker: 0.9.7 -> 0.10.1
Date: Fri, 09 Nov 2018 00:16:37 +0000
Message-ID: <49952.c437204190@nixpkgs.nixlore.dev>
In-Reply-To: <49952@nixpkgs.nixlore.dev>
References: <49952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49952#issuecomment-437204190
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49952&attempt_id=ab849bad-0c29-49ac-9f4c-f0f209d30f26)

Attempted: joker

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q9j6v9f93hm4d7qyvlbi32w8jdpy9g0y-joker-0.10.1-bin
shrinking /nix/store/q9j6v9f93hm4d7qyvlbi32w8jdpy9g0y-joker-0.10.1-bin/bin/joker
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q9j6v9f93hm4d7qyvlbi32w8jdpy9g0y-joker-0.10.1-bin/bin
patching script interpreter paths in /nix/store/q9j6v9f93hm4d7qyvlbi32w8jdpy9g0y-joker-0.10.1-bin
checking for references to /build in /nix/store/q9j6v9f93hm4d7qyvlbi32w8jdpy9g0y-joker-0.10.1-bin...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/q9j6v9f93hm4d7qyvlbi32w8jdpy9g0y-joker-0.10.1-bin
```
