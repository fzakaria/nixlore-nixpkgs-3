From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drumkv1: 0.9.2 -> 0.9.3
Date: Mon, 19 Nov 2018 23:12:47 +0000
Message-ID: <50800.c440076267@nixpkgs.nixlore.dev>
In-Reply-To: <50800@nixpkgs.nixlore.dev>
References: <50800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50800#issuecomment-440076267
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50800&attempt_id=64167a33-4f8c-40c3-8d62-173ad0a4b403)

Attempted: drumkv1

Partial log (click to expand)
```
shrinking /nix/store/48kmm94xldc0f5a3llz8v1sgxnip2yrw-drumkv1-0.9.3/lib/lv2/drumkv1.lv2/drumkv1_ui.so
shrinking /nix/store/48kmm94xldc0f5a3llz8v1sgxnip2yrw-drumkv1-0.9.3/lib/lv2/drumkv1.lv2/drumkv1.so
shrinking /nix/store/48kmm94xldc0f5a3llz8v1sgxnip2yrw-drumkv1-0.9.3/bin/drumkv1_jack
gzipping man pages under /nix/store/48kmm94xldc0f5a3llz8v1sgxnip2yrw-drumkv1-0.9.3/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/48kmm94xldc0f5a3llz8v1sgxnip2yrw-drumkv1-0.9.3/lib  /nix/store/48kmm94xldc0f5a3llz8v1sgxnip2yrw-drumkv1-0.9.3/bin
patching script interpreter paths in /nix/store/48kmm94xldc0f5a3llz8v1sgxnip2yrw-drumkv1-0.9.3
checking for references to /build in /nix/store/48kmm94xldc0f5a3llz8v1sgxnip2yrw-drumkv1-0.9.3...
postPatchMkspecs
/nix/store/48kmm94xldc0f5a3llz8v1sgxnip2yrw-drumkv1-0.9.3
```
