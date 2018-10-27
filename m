From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbake: 2.6.2 -> 2.6.3
Date: Sat, 27 Oct 2018 18:53:40 +0000
Message-ID: <49302.c433646063@nixpkgs.nixlore.dev>
In-Reply-To: <49302@nixpkgs.nixlore.dev>
References: <49302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49302#issuecomment-433646063
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49302&attempt_id=d87f1899-8777-4651-b74f-7e92e87a3846)

Attempted: jbake

Partial log (click to expand)
```
'lib/snappy-java-1.1.0.1.jar' -> '/nix/store/9ahgxgdsrnwlrh6hbc73hcq483g3vgcz-jbake-2.6.3/lib/snappy-java-1.1.0.1.jar'
'lib/logging' -> '/nix/store/9ahgxgdsrnwlrh6hbc73hcq483g3vgcz-jbake-2.6.3/lib/logging'
'lib/logging/logback.xml' -> '/nix/store/9ahgxgdsrnwlrh6hbc73hcq483g3vgcz-jbake-2.6.3/lib/logging/logback.xml'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9ahgxgdsrnwlrh6hbc73hcq483g3vgcz-jbake-2.6.3
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9ahgxgdsrnwlrh6hbc73hcq483g3vgcz-jbake-2.6.3/lib  /nix/store/9ahgxgdsrnwlrh6hbc73hcq483g3vgcz-jbake-2.6.3/bin
patching script interpreter paths in /nix/store/9ahgxgdsrnwlrh6hbc73hcq483g3vgcz-jbake-2.6.3
checking for references to /build in /nix/store/9ahgxgdsrnwlrh6hbc73hcq483g3vgcz-jbake-2.6.3...
/nix/store/9ahgxgdsrnwlrh6hbc73hcq483g3vgcz-jbake-2.6.3
```
