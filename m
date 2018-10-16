From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awf: 1.3.1 -> 1.4.0
Date: Tue, 16 Oct 2018 08:01:58 +0000
Message-ID: <48543.c430140384@nixpkgs.nixlore.dev>
In-Reply-To: <48543@nixpkgs.nixlore.dev>
References: <48543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48543#issuecomment-430140384
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48543&attempt_id=65af063c-d152-4c41-8148-e184b627ce5c)

Attempted: awf

Partial log (click to expand)
```
post-installation fixup
Wrapping program /nix/store/y6hc10dzagjfzxjpx8a7sf8idjr4lzk8-awf-1.4.0/bin/awf-gtk3
Wrapping program /nix/store/y6hc10dzagjfzxjpx8a7sf8idjr4lzk8-awf-1.4.0/bin/awf-gtk2
shrinking RPATHs of ELF executables and libraries in /nix/store/y6hc10dzagjfzxjpx8a7sf8idjr4lzk8-awf-1.4.0
shrinking /nix/store/y6hc10dzagjfzxjpx8a7sf8idjr4lzk8-awf-1.4.0/bin/.awf-gtk2-wrapped
shrinking /nix/store/y6hc10dzagjfzxjpx8a7sf8idjr4lzk8-awf-1.4.0/bin/.awf-gtk3-wrapped
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y6hc10dzagjfzxjpx8a7sf8idjr4lzk8-awf-1.4.0/bin
patching script interpreter paths in /nix/store/y6hc10dzagjfzxjpx8a7sf8idjr4lzk8-awf-1.4.0
checking for references to /build in /nix/store/y6hc10dzagjfzxjpx8a7sf8idjr4lzk8-awf-1.4.0...
```
