From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chirp: 20181009 -> 20181018
Date: Sat, 10 Nov 2018 10:01:41 +0000
Message-ID: <50152.c437572558@nixpkgs.nixlore.dev>
In-Reply-To: <50152@nixpkgs.nixlore.dev>
References: <50152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50152#issuecomment-437572558
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50152&attempt_id=df759e72-c9b5-48ca-a824-a8173533ff91)

Attempted: chirp

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zwydcjwip3wjspv5jskhizszzpqqxhxc-chirp-daily-20181018
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zwydcjwip3wjspv5jskhizszzpqqxhxc-chirp-daily-20181018/bin
patching script interpreter paths in /nix/store/zwydcjwip3wjspv5jskhizszzpqqxhxc-chirp-daily-20181018
/nix/store/zwydcjwip3wjspv5jskhizszzpqqxhxc-chirp-daily-20181018/share/chirp/rpttool: interpreter directive changed from "/usr/bin/env python" to "/nix/store/2brlr94ahy3a9mvcjy0qbqpv8zrb7b7s-python-2.7.15/bin/python"
/nix/store/zwydcjwip3wjspv5jskhizszzpqqxhxc-chirp-daily-20181018/share/chirp/chirpw: interpreter directive changed from "/usr/bin/env python" to "/nix/store/2brlr94ahy3a9mvcjy0qbqpv8zrb7b7s-python-2.7.15/bin/python"
checking for references to /build in /nix/store/zwydcjwip3wjspv5jskhizszzpqqxhxc-chirp-daily-20181018...
/nix/store/zwydcjwip3wjspv5jskhizszzpqqxhxc-chirp-daily-20181018
```
