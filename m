From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xidlehook: 0.5.0 -> 0.6.0
Date: Thu, 08 Nov 2018 16:36:59 +0000
Message-ID: <49916.c437062880@nixpkgs.nixlore.dev>
In-Reply-To: <49916@nixpkgs.nixlore.dev>
References: <49916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49916#issuecomment-437062880
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49916&attempt_id=018bb12d-e389-4553-b0ab-a69a19535c67)

Attempted: xidlehook

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/n8f7c9j63mv3zd8hliy5vp6sskzmp802-xidlehook-0.6.0
shrinking /nix/store/n8f7c9j63mv3zd8hliy5vp6sskzmp802-xidlehook-0.6.0/bin/xidlehook
shrinking RPATHs of ELF executables and libraries in /nix/store/n8f7c9j63mv3zd8hliy5vp6sskzmp802-xidlehook-0.6.0
shrinking /nix/store/n8f7c9j63mv3zd8hliy5vp6sskzmp802-xidlehook-0.6.0/bin/xidlehook
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n8f7c9j63mv3zd8hliy5vp6sskzmp802-xidlehook-0.6.0/bin
patching script interpreter paths in /nix/store/n8f7c9j63mv3zd8hliy5vp6sskzmp802-xidlehook-0.6.0
checking for references to /build in /nix/store/n8f7c9j63mv3zd8hliy5vp6sskzmp802-xidlehook-0.6.0...
warning: working around a Linux kernel bug by creating a hole of 1822720 bytes in ‘/nix/store/n8f7c9j63mv3zd8hliy5vp6sskzmp802-xidlehook-0.6.0/bin/xidlehook’
/nix/store/n8f7c9j63mv3zd8hliy5vp6sskzmp802-xidlehook-0.6.0
```
