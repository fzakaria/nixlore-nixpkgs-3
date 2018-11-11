From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libredirect: Add support for Darwin
Date: Sun, 11 Nov 2018 23:29:09 +0000
Message-ID: <50246.c437715611@nixpkgs.nixlore.dev>
In-Reply-To: <50246@nixpkgs.nixlore.dev>
References: <50246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50246#issuecomment-437715611
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50246&attempt_id=abd03199-2a6a-4f5b-b83c-bb5569dd39d3)

Attempted: libredirect

Partial log (click to expand)
```
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i0qwzfwxmbvn85i63yj5ml8bcv72lcll-libredirect-0
shrinking /nix/store/i0qwzfwxmbvn85i63yj5ml8bcv72lcll-libredirect-0/lib/libredirect.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i0qwzfwxmbvn85i63yj5ml8bcv72lcll-libredirect-0/lib
patching script interpreter paths in /nix/store/i0qwzfwxmbvn85i63yj5ml8bcv72lcll-libredirect-0
checking for references to /build in /nix/store/i0qwzfwxmbvn85i63yj5ml8bcv72lcll-libredirect-0...
/nix/store/i0qwzfwxmbvn85i63yj5ml8bcv72lcll-libredirect-0
```
