From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add spruned application and nixos module
Date: Sat, 17 Nov 2018 21:13:54 +0000
Message-ID: <50382.c439648084@nixpkgs.nixlore.dev>
In-Reply-To: <50382@nixpkgs.nixlore.dev>
References: <50382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50382#issuecomment-439648084
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50382&attempt_id=aa3fc3af-942b-4f0b-ab70-6b1a4ce731f7)

Attempted: python, spruned

Partial log (click to expand)
```
/build/spruned-0.0.4b4
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pjgip2k6jfk475rrrwcx7k634s1a6k08-spruned-0.0.4b4
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pjgip2k6jfk475rrrwcx7k634s1a6k08-spruned-0.0.4b4/lib  /nix/store/pjgip2k6jfk475rrrwcx7k634s1a6k08-spruned-0.0.4b4/bin
patching script interpreter paths in /nix/store/pjgip2k6jfk475rrrwcx7k634s1a6k08-spruned-0.0.4b4
checking for references to /build in /nix/store/pjgip2k6jfk475rrrwcx7k634s1a6k08-spruned-0.0.4b4...
wrapping `/nix/store/pjgip2k6jfk475rrrwcx7k634s1a6k08-spruned-0.0.4b4/bin/spruned'...
/nix/store/2brlr94ahy3a9mvcjy0qbqpv8zrb7b7s-python-2.7.15
/nix/store/pjgip2k6jfk475rrrwcx7k634s1a6k08-spruned-0.0.4b4
```
