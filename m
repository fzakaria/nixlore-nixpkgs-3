From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hashcat: 4.2.1 -> 5.0.0
Date: Sat, 17 Nov 2018 20:47:41 +0000
Message-ID: <50523.c439646480@nixpkgs.nixlore.dev>
In-Reply-To: <50523@nixpkgs.nixlore.dev>
References: <50523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50523#issuecomment-439646480
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50523&attempt_id=1a5c7b9b-6061-4b53-a393-3afe0ef4c693)

Attempted: hashcat

Partial log (click to expand)
```
install -m 755 hashcat                                   /nix/store/blmkjlzzj6vy54q0dmsazc2hbr9ms34y-hashcat-5.0.0/bin/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/blmkjlzzj6vy54q0dmsazc2hbr9ms34y-hashcat-5.0.0
shrinking /nix/store/blmkjlzzj6vy54q0dmsazc2hbr9ms34y-hashcat-5.0.0/bin/hashcat
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/blmkjlzzj6vy54q0dmsazc2hbr9ms34y-hashcat-5.0.0/bin
patching script interpreter paths in /nix/store/blmkjlzzj6vy54q0dmsazc2hbr9ms34y-hashcat-5.0.0
/nix/store/blmkjlzzj6vy54q0dmsazc2hbr9ms34y-hashcat-5.0.0/share/doc/hashcat/extra/tab_completion/install: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/blmkjlzzj6vy54q0dmsazc2hbr9ms34y-hashcat-5.0.0...
/nix/store/blmkjlzzj6vy54q0dmsazc2hbr9ms34y-hashcat-5.0.0
```
