From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httpie: 0.9.9 -> 1.0.0
Date: Sat, 10 Nov 2018 00:26:56 +0000
Message-ID: <50091.c437536312@nixpkgs.nixlore.dev>
In-Reply-To: <50091@nixpkgs.nixlore.dev>
References: <50091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50091#issuecomment-437536312
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50091&attempt_id=e1c9bd82-c3b7-4eb0-94a0-8a4cc2ae7035)

Attempted: httpie

Partial log (click to expand)
```
Successfully installed httpie-1.0.0
/build/httpie-1.0.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xh0ml0s5jmy6d9q0bcjsxdq54n06dvbn-httpie-1.0.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xh0ml0s5jmy6d9q0bcjsxdq54n06dvbn-httpie-1.0.0/lib  /nix/store/xh0ml0s5jmy6d9q0bcjsxdq54n06dvbn-httpie-1.0.0/bin
patching script interpreter paths in /nix/store/xh0ml0s5jmy6d9q0bcjsxdq54n06dvbn-httpie-1.0.0
checking for references to /build in /nix/store/xh0ml0s5jmy6d9q0bcjsxdq54n06dvbn-httpie-1.0.0...
wrapping `/nix/store/xh0ml0s5jmy6d9q0bcjsxdq54n06dvbn-httpie-1.0.0/bin/http'...
/nix/store/xh0ml0s5jmy6d9q0bcjsxdq54n06dvbn-httpie-1.0.0
```
