From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v8: build with gcc6
Date: Thu, 08 Mar 2018 22:15:14 +0000
Message-ID: <36515.c371643128@nixpkgs.nixlore.dev>
In-Reply-To: <36515@nixpkgs.nixlore.dev>
References: <36515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36515#issuecomment-371643128
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36515&attempt_id=7f4c53f1-d08c-47b4-a12f-fd897c5ded54)

Partial log (click to expand)
```
shrinking /nix/store/2rrq4c2c5wfnl0qgifdnkzy6lm7v30xf-v8-5.4.232/lib/libv8.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2rrq4c2c5wfnl0qgifdnkzy6lm7v30xf-v8-5.4.232/lib  /nix/store/2rrq4c2c5wfnl0qgifdnkzy6lm7v30xf-v8-5.4.232/bin
patching script interpreter paths in /nix/store/2rrq4c2c5wfnl0qgifdnkzy6lm7v30xf-v8-5.4.232
checking for references to /build in /nix/store/2rrq4c2c5wfnl0qgifdnkzy6lm7v30xf-v8-5.4.232...
shrinking RPATHs of ELF executables and libraries in /nix/store/2rrq4c2c5wfnl0qgifdnkzy6lm7v30xf-v8-5.4.232
shrinking /nix/store/2rrq4c2c5wfnl0qgifdnkzy6lm7v30xf-v8-5.4.232/bin/d8
shrinking /nix/store/2rrq4c2c5wfnl0qgifdnkzy6lm7v30xf-v8-5.4.232/bin/mksnapshot
shrinking /nix/store/2rrq4c2c5wfnl0qgifdnkzy6lm7v30xf-v8-5.4.232/lib/libv8.so
/nix/store/2rrq4c2c5wfnl0qgifdnkzy6lm7v30xf-v8-5.4.232
```
