From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbolt: cleanup
Date: Tue, 30 Oct 2018 22:55:13 +0000
Message-ID: <49495.c434499590@nixpkgs.nixlore.dev>
In-Reply-To: <49495@nixpkgs.nixlore.dev>
References: <49495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49495#issuecomment-434499590
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49495&attempt_id=68814dbd-48f9-473d-9833-01161270d5cb)

Attempted: thunderbolt

Partial log (click to expand)
```
shrinking /nix/store/hjbpvfhn9cm5wybay8fykw3ma42w5jwp-thunderbolt-0.9.3/bin/tbtadm
shrinking /nix/store/hjbpvfhn9cm5wybay8fykw3ma42w5jwp-thunderbolt-0.9.3/bin/tbtacl-write
gzipping man pages under /nix/store/hjbpvfhn9cm5wybay8fykw3ma42w5jwp-thunderbolt-0.9.3/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hjbpvfhn9cm5wybay8fykw3ma42w5jwp-thunderbolt-0.9.3/bin
patching script interpreter paths in /nix/store/hjbpvfhn9cm5wybay8fykw3ma42w5jwp-thunderbolt-0.9.3
/nix/store/hjbpvfhn9cm5wybay8fykw3ma42w5jwp-thunderbolt-0.9.3/bin/tbtacl: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/hjbpvfhn9cm5wybay8fykw3ma42w5jwp-thunderbolt-0.9.3/bin/tbtxdomain: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/hjbpvfhn9cm5wybay8fykw3ma42w5jwp-thunderbolt-0.9.3...
/nix/store/hjbpvfhn9cm5wybay8fykw3ma42w5jwp-thunderbolt-0.9.3
```
